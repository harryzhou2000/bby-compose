"""Play named LilyPond/MIDI parts on independent sfizz instruments."""
import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from contextlib import ExitStack, contextmanager
from dataclasses import dataclass
import json
import math
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

import mido
import numpy as np
import soundfile as sf

from .a1_piano import stereo_room
from .cli import compile_midi, save_json
from .production import ROOT, sha256
from .sfizz import BLOCK, LIBRARY, RATE, VOICES, load_library, sampler

VPO = ROOT / 'instruments/Virtual-Playing-Orchestra3'
MAX_RELEASE = 20  # seconds beyond the end of the MIDI, never truncate a sounding part


@dataclass(frozen=True)
class Part:
    sfz: str
    gain_db: float = 0
    pan: float = 0
    cc1: tuple = ()
    switches: tuple = ()

    def balance(self):
        """Constant-power stereo balance, unity on both channels at center."""
        if not math.isfinite(self.gain_db) or not -1 <= self.pan <= 1:
            raise ValueError(f'Invalid gain or stereo balance for {self.sfz}')
        return (10 ** (self.gain_db / 20) *
                np.sqrt(np.array([1 - self.pan, 1 + self.pan], dtype=np.float32)))


def absolute(track):
    tick = 0
    for msg in track:
        tick += msg.time
        yield tick, msg


def points(curve, ppq, end):
    previous = -1
    for beat, value in curve:
        tick = round(beat * ppq)
        if beat < 0 or not previous < tick <= end or not isinstance(value, int) or not 0 <= value <= 127:
            raise ValueError(f'Invalid or unordered automation point {(beat, value)}')
        yield tick, value
        previous = tick


def automate(track, part, ppq):
    """Merge per-part controls into the score, preserving all original event times."""
    source = list(absolute(track))
    channels = {msg.channel for _, msg in source if hasattr(msg, 'channel')}
    if len(channels) != 1:
        raise ValueError(f'Use one channel per named track: {track.name}')
    channel = channels.pop()
    end = source[-1][0]
    extra = []
    if part.cc1 and any(m.type == 'control_change' and m.control == 1 for _, m in source):
        raise ValueError(f'CC1 specified in both score and mapping for {track.name}')
    previous = None
    for tick, value in points(part.cc1, ppq, end):
        # Send only changes of integer CC value, with a linear ramp in beat time.
        start, initial = previous if previous else (tick, value)
        last = initial if previous else None
        steps = min(tick - start, abs(value - initial)) or 1
        for j in range(1, steps + 1):
            v = round(initial + (value - initial) * j / steps)
            if v != last:
                at = start + round((tick - start) * j / steps)
                extra.append((at, mido.Message('control_change', channel=channel, control=1, value=v)))
                last = v
        previous = tick, value
    for tick, key in points(part.switches, ppq, end - 1):
        extra.append((tick, mido.Message('note_on', channel=channel, note=key, velocity=100)))
        extra.append((tick + 1, mido.Message('note_off', channel=channel, note=key, velocity=0)))
    # Preserve metadata at the head of each track. CC and keyswitch setup must
    # precede musical attacks at that tick, including the first downbeat.
    merged = sorted(extra + source, key=lambda item: (
        item[0], item[1].type == 'end_of_track', not item[1].is_meta))
    track.clear()
    previous_tick = 0
    for tick, msg in merged:
        track.append(msg.copy(time=tick - previous_tick))
        previous_tick = tick


def schedule(midi, parts):
    """Return a performance MIDI and sample-accurate queues with one common tempo clock."""
    if midi.type == 2 or midi.ticks_per_beat <= 0:
        raise ValueError('A synchronous PPQ MIDI file is required')
    perf = mido.MidiFile(type=midi.type, ticks_per_beat=midi.ticks_per_beat)
    events, queues = [], {}
    end = 0
    for original in midi.tracks:
        track = mido.MidiTrack(original)
        perf.tracks.append(track)
        # LilyPond emits a trailing colon for a named staff with an unnamed voice.
        name = track.name.removesuffix(':')
        playable = any(not m.is_meta and m.type != 'program_change' for m in track)
        if playable:
            if not name or name not in parts or name in queues:
                raise ValueError(f'Missing, unmapped or duplicate MIDI part: {name!r}')
            queues[name] = []
            automate(track, parts[name], midi.ticks_per_beat)
        held = Counter()
        for tick, msg in absolute(track):
            end = max(tick, end)
            if msg.type == 'set_tempo':
                if msg.tempo <= 0:
                    raise ValueError('Invalid MIDI tempo')
                events.append((tick, None, msg))
            elif not msg.is_meta and msg.type != 'program_change':
                if msg.type in ('note_on', 'note_off'):
                    on = msg.type == 'note_on' and msg.velocity > 0
                    held[msg.note] += 1 if on else -1
                    if held[msg.note] < 0:
                        raise ValueError(f'{name}: unmatched release at tick {tick} for key {msg.note}')
                events.append((tick, name, msg))
        if any(held.values()):
            raise ValueError(f'{name}: hanging notes {list(held.elements())}')
    if not queues or parts.keys() != queues.keys():
        raise ValueError(f'No matching MIDI tracks for parts: {sorted(parts.keys() - queues.keys())}')

    tempo, last, elapsed = 500000, 0, 0
    denominator = midi.ticks_per_beat * 1_000_000
    # Retain integer tick × microsecond products. Round only at the sample boundary.
    for tick, name, msg in sorted(events, key=lambda e: e[0]):
        elapsed += (tick - last) * tempo
        last = tick
        frame = (elapsed * RATE + denominator // 2) // denominator
        if name is None:
            tempo = msg.tempo
            for queue in queues.values():
                queue.append((frame, msg))
        else:
            queues[name].append((frame, msg))
    score_frames = ((elapsed + (end - last) * tempo) * RATE + denominator // 2) // denominator
    return perf, queues, score_frames


class Player:
    def __init__(self, name, synth, queue, balance, stem):
        self.name, self.synth, self.queue = name, synth, queue
        self.balance, self.stem = balance, stem
        self.index = 0
        self.peak = 0.
        self.voices = 0
        self.counts = Counter()

    def mix(self, start, bus):
        while self.index < len(self.queue) and self.queue[self.index][0] < start + len(bus):
            frame, msg = self.queue[self.index]
            self.synth.send(frame - start, msg)
            kind = 'note_off' if msg.type == 'note_on' and not msg.velocity else msg.type
            self.counts[kind] += 1
            self.index += 1
        audio = self.synth.block() * self.balance
        peak = float(np.max(np.abs(audio)))
        if not math.isfinite(peak):
            raise ValueError(f'{self.name}: non-finite audio at sample {start}')
        self.peak = max(peak, self.peak)
        self.voices = max(self.voices, self.synth.voices)
        bus += audio
        if self.stem:
            self.stem.write(audio)
        return not peak and not self.synth.voices and self.index == len(self.queue)


def check_vpo(patch, part, info):
    """Check the flat WAV mappings used by VPO, including partially missing banks."""
    text = re.sub(r'//[^\n]*', '', patch.read_text(errors='replace'))
    samples = {s.replace('\\', '/') for s in re.findall(r'\bsample\s*=\s*([^\r\n]+?\.wav)', text, re.I)}
    if info['preloaded'] != len(samples) or info['regions'] != text.count('<region>'):
        raise ValueError(f'Incomplete VPO patch {patch}: expected {len(samples)} samples and '
                         f'{text.count("<region>")} regions, got {info}')
    if part.switches:
        names = ('c', 'c#', 'd', 'd#', 'e', 'f', 'f#', 'g', 'g#', 'a', 'a#', 'b')
        switches = set(re.findall(r'\bsw_last\s*=\s*(\S+)', text.lower()))
        for _, key in part.switches:
            if str(key) not in switches and f'{names[key % 12]}{key // 12 - 1}' not in switches:
                raise ValueError(f'{patch}: no keyswitch for MIDI note {key}')


def play(parts, queues, score_frames, folder, *, library=LIBRARY, bank=VPO, stems=False,
         block_size=BLOCK):
    """Render all parts in lockstep. Only the stereo sum spans the whole performance."""
    lib = load_library(library)
    players, reports = [], {}
    limit = score_frames + MAX_RELEASE * RATE
    bus = np.zeros((limit + block_size, 2), dtype=np.float32)
    with ExitStack() as stack:
        for number, (name, part) in enumerate(parts.items(), 1):
            patch = (bank / part.sfz).resolve(strict=True)
            synth = stack.enter_context(sampler(lib, patch, block_size=block_size))
            if (bank / 'VPO-install.json').is_file() and patch.is_relative_to(bank.resolve()):
                check_vpo(patch, part, synth.info)
            stem = None
            report = dict(sfz=part.sfz, sfz_sha256=sha256(patch), gain_db=part.gain_db,
                          pan=part.pan, switches=len(part.switches), **synth.info)
            reports[name] = report
            if stems:
                slug = re.sub(r'[^a-z0-9]+', '-', name.lower()).strip('-')
                report['stem'] = f'{number:02d}-{slug}.wav'
                stem = stack.enter_context(sf.SoundFile(folder / report['stem'], 'w',
                                                       RATE, 2, subtype='FLOAT'))
            players.append(Player(name, synth, queues[name], part.balance(), stem))

        for start in range(0, limit, block_size):
            block = bus[start:start + block_size]
            quiet = start >= score_frames
            for player in players:
                if not player.mix(start, block):
                    quiet = False
            if quiet:
                break
        else:
            stuck = [p.name for p in players if p.synth.voices or p.index != len(p.queue)]
            raise RuntimeError(f'Unfinished playback after {MAX_RELEASE}s of tail: {stuck}')
        for p in players:
            if p.peak < 1e-7 or p.counts['note_on'] != p.counts['note_off']:
                raise ValueError(f'{p.name}: silent or unbalanced part')
            reports[p.name].update(peak=p.peak, peak_voices=p.voices, final_voices=p.synth.voices,
                                   events=dict(p.counts))
    return bus[:start + block_size], reports


def _single_part(name, part, queue, frames, library, bank, path):
    """Keep a player's entire phrase and release tail in one sfizz instance."""
    bus, reports = play({name: part}, {name: queue}, frames, path.parent,
                        library=library, bank=bank)
    sf.write(path, bus, RATE, subtype='FLOAT')
    return reports[name], len(bus)


def play_parallel(parts, queues, score_frames, folder, *, library, bank, stems, jobs):
    """Parallelize across players, preserving the summation order and common clock."""
    with TemporaryDirectory(dir=folder) as tmp:
        paths = {name: Path(tmp) / f'{i:02d}.wav' for i, name in enumerate(parts, 1)}
        with ProcessPoolExecutor(max_workers=jobs) as pool:
            tasks = {name: pool.submit(_single_part, name, part, queues[name], score_frames,
                                       library, bank, paths[name]) for name, part in parts.items()}
            results = {name: task.result() for name, task in tasks.items()}
        frames = max(size for _, size in results.values())
        bus = np.zeros((frames, 2), dtype=np.float32)
        reports = {}
        for name, (report, size) in results.items():
            path = paths[name]
            audio, _ = sf.read(path, dtype='float32')
            bus[:size] += audio
            if stems:
                slug = re.sub(r'[^a-z0-9]+', '-', name.lower()).strip('-')
                report['stem'] = f'{path.stem}-{slug}.wav'
                if size < frames:
                    with sf.SoundFile(path, 'r+') as f:
                        f.seek(size)
                        f.write(np.zeros((frames - size, 2), dtype=np.float32))
                path.replace(folder / report['stem'])
            reports[name] = report
    return bus, reports


@contextmanager
def sampler_log(path):
    """Keep the native loader's thread-priority chatter out of a CLI session."""
    with path.open('wb') as stream, os.fdopen(os.dup(2), 'wb') as original:
        try:
            os.dup2(stream.fileno(), 2)
            yield
        finally:
            os.dup2(original.fileno(), 2)


def render(score, folder, *, mapping=None, bank=VPO, library=LIBRARY, stems=False, mp3=False,
           log_native=False, jobs=1):
    mapping = mapping or score.with_suffix('.orchestra.json')
    config = json.loads(mapping.read_text())
    parts = {name: Part(**values) for name, values in config['parts'].items()}
    wet = config.get('room', .24)
    if not 0 <= wet <= 1:
        raise ValueError('room must be between 0 and 1')
    folder.mkdir(parents=True, exist_ok=False)
    if score.suffix == '.ly':
        midi = folder / 'score.midi'
        compile_midi(score, midi)
    else:
        midi = score
    perf, queues, score_frames = schedule(mido.MidiFile(midi), parts)
    performance = folder / 'performance.midi'
    perf.save(performance)
    with ExitStack() as stack:
        if log_native:
            stack.enter_context(sampler_log(folder / 'sfizz.log'))
        options = dict(bank=bank, library=library, stems=stems)
        if jobs == 1:
            bus, reports = play(parts, queues, score_frames, folder, **options)
        else:
            bus, reports = play_parallel(parts, queues, score_frames, folder, jobs=jobs, **options)
    # Include the entire 65,536-frame impulse response and a little silence.
    audio = stereo_room(np.pad(bus, ((0, RATE * 3 // 2), (0, 0))), width=1, wet=wet) if wet else bus
    peak = float(np.max(np.abs(audio)))
    if not math.isfinite(peak) or peak < 1e-7:
        raise ValueError('Silent or invalid orchestral mix')
    gain = 10 ** (-1.3 / 20) / peak
    wav = folder / 'mix.wav'
    sf.write(wav, audio * gain, RATE, subtype='PCM_24')
    if mp3:
        subprocess.run(['ffmpeg', '-nostdin', '-v', 'error', '-i', wav, '-c:a', 'libmp3lame',
                        '-b:a', '320k', wav.with_suffix('.mp3')], check=True)
    for part in reports.values():
        if stems:
            part['stem_sha256'] = sha256(folder / part['stem'])
    report = dict(score=str(score), score_sha256=sha256(score), mapping=str(mapping),
                  mapping_sha256=sha256(mapping), performance_sha256=sha256(performance),
                  midi_sha256=sha256(midi), bank=str(bank), sfizz_sha256=sha256(library),
                  rate=RATE, block=BLOCK, sfizz_library=str(library),
                  voices_per_part=VOICES, score_frames=score_frames, dry_frames=len(bus),
                  frames=len(audio), duration_seconds=len(audio) / RATE, room=wet,
                  master_gain_db=20 * math.log10(gain), wav_sha256=sha256(wav), parts=reports)
    if mp3:
        report['mp3_sha256'] = sha256(wav.with_suffix('.mp3'))
    save_json(folder / 'render.json', report)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('score', type=Path, help='LilyPond score or MIDI with named tracks')
    parser.add_argument('-o', '--output', type=Path, required=True, help='new output directory')
    parser.add_argument('--mapping', type=Path, help='defaults to <score>.orchestra.json')
    parser.add_argument('--bank', type=Path, default=VPO, help='root for SFZ paths')
    parser.add_argument('--library', type=Path, default=LIBRARY, help='path to libsfizz')
    parser.add_argument('--stems', action='store_true', help='keep aligned stereo parts before room and master gain')
    parser.add_argument('--jobs', type=int, default=1, help='parallel players using temporary float WAVs')
    parser.add_argument('--mp3', action='store_true', help='also encode a 320 kbps MP3 using ffmpeg')
    args = parser.parse_args()
    report = render(args.score, args.output, mapping=args.mapping, bank=args.bank, library=args.library,
                    stems=args.stems, mp3=args.mp3, log_native=True, jobs=args.jobs)
    print(f"{len(report['parts'])} parts, {report['duration_seconds']:.3f} seconds, {args.output / 'mix.wav'}")


if __name__ == '__main__':
    main()
