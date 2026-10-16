from collections import Counter, defaultdict, deque
from pathlib import Path
import argparse
import hashlib
import json
import os
import shutil
import subprocess

import mido
import numpy as np
import soundfile as sf

from .lmms import TICKS, extract, lily_source
from .timing import curve_values, tempo_changes, tempo_clock

ROOT = Path(__file__).resolve().parents[2]


def tool(name):
    candidates = {"lilypond": ROOT / ".tools/lilypond-2.26.0/bin/lilypond",
                  "musicxml2ly": ROOT / ".tools/lilypond-2.26.0/bin/musicxml2ly",
                  "fluidsynth": ROOT / ".tools/usr-root/usr/bin/fluidsynth"}
    override = os.environ.get(name.upper())
    if override:
        return override
    local = candidates[name]
    if local.is_file():
        return str(local)
    installed = shutil.which(name)
    if installed:
        return installed
    raise ValueError(f"Missing {name}; see README.md for project-local setup")


def run(command, log):
    log.parent.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    env["XDG_CACHE_HOME"] = str(ROOT / "build/cache")
    with log.open("w") as output:
        result = subprocess.run(list(map(str, command)), stdout=output, stderr=subprocess.STDOUT,
                                env=env, timeout=180)
    if result.returncode:
        raise ValueError(f"Command failed ({result.returncode}); see {log}")


def save_json(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n")


def import_lmms(args):
    output = Path(args.output)
    performance = output.with_suffix(".performance.json")
    if output.exists() or performance.exists():
        raise ValueError("Import destination already exists; choose a new output to protect composition edits")
    data = extract(Path(args.source))
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(lily_source(data))
    save_json(performance, data)
    print(f"Imported {sum(len(t['notes']) for t in data['tracks'])} notes into {output}")
    print(f"Performance source: {performance}; tempo {data['bpm']:g} BPM")


def compile_midi(source, output):
    output.parent.mkdir(parents=True, exist_ok=True)
    run([tool("lilypond"), "-dno-print-pages", "-dno-point-and-click", "-o", output.with_suffix(""),
         source.resolve()], output.with_suffix(".lilypond.log"))
    generated = output.with_suffix(".midi")
    if not generated.exists():
        raise ValueError("LilyPond produced no MIDI; the score needs a \\midi {} block")
    if generated != output:
        generated.replace(output)


def events(mid):
    """Absolute LMMS ticks, independent of the MIDI file's PPQ."""
    result = []
    active = defaultdict(deque)
    tick = 0
    for message in mido.merge_tracks(mid.tracks):
        tick += message.time
        scaled = tick * TICKS / mid.ticks_per_beat
        if message.type == "note_on" and message.velocity:
            active[(message.channel, message.note)].append((scaled, message.velocity))
        elif message.type == "note_off" or (message.type == "note_on" and message.velocity == 0):
            key = (message.channel, message.note)
            if not active[key]:
                raise ValueError(f"Unmatched MIDI note-off: {key}")
            start, velocity = active[key].popleft()
            result.append((message.channel, round(start, 6), message.note, round(scaled-start, 6), velocity))
    if any(active.values()):
        raise ValueError("MIDI has hanging notes")
    return result


def expected_events(data):
    return [(n["channel"], n["tick"], n["pitch"], n["duration"], n["velocity"])
            for t in data["tracks"] for n in t["notes"]]


def apply_velocities(mid, data):
    """Restore source velocities only for unchanged (channel, onset, pitch) events."""
    velocities = defaultdict(deque)
    for channel, tick, pitch, _, velocity in expected_events(data):
        velocities[(channel, tick, pitch)].append(velocity)
    matched = changed = 0
    for track in mid.tracks:
        tick = 0
        for message in track:
            tick += message.time
            if message.type == "note_on" and message.velocity:
                key = (message.channel, round(tick*TICKS/mid.ticks_per_beat, 6), message.note)
                if velocities[key]:
                    message.velocity = velocities[key].popleft()
                    matched += 1
                else:
                    changed += 1
    return dict(restored_velocities=matched, new_or_moved_notes=changed)


def envelope(data, track, frames, rate):
    # Evaluate gain in score ticks, then map audio samples through the tempo clock.
    ticks, seconds, seconds_per_tick = tempo_clock(data)
    last_time = frames/rate
    last_segment = max(0, np.searchsorted(seconds, last_time, side="right")-1)
    count = int(ticks[last_segment] + (last_time-seconds[last_segment])/seconds_per_tick[last_segment])+2
    values = curve_values(track["initial_volume"], track["volume"], count)
    result = np.empty(frames, dtype=np.float32)
    for start in range(0, frames, 262144):
        end = min(frames, start+262144)
        sample_times = np.arange(start, end)/rate
        segments = np.maximum(0, np.searchsorted(seconds, sample_times, side="right")-1)
        sample_ticks = (ticks[segments] + (sample_times-seconds[segments])/seconds_per_tick[segments])
        indices = np.minimum(np.floor(sample_ticks+1e-9).astype(int), len(values)-1)
        result[start:end] = values[indices] / 100 * data["master_volume"] / 100
    return result


def render(args):
    source = Path(args.source)
    output = Path(args.output)
    if output.suffix.lower() != ".wav":
        raise ValueError("Audio output must be a .wav path")
    font = Path(args.soundfont)
    if not font.is_file():
        raise ValueError(f"SoundFont not found: {font}")
    work = ROOT / "build" / output.stem
    work.mkdir(parents=True, exist_ok=True)
    midi_path = work / "score.mid"
    if source.suffix == ".ly":
        compile_midi(source, midi_path)
    else:
        shutil.copyfile(source, midi_path)
    mid = mido.MidiFile(midi_path)
    performance_path = Path(args.performance) if args.performance else source.with_suffix(".performance.json")
    data = json.loads(performance_path.read_text()) if performance_path.exists() else None
    report = dict(source=str(source), source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                  soundfont=str(font.resolve()), soundfont_sha256=hashlib.sha256(font.read_bytes()).hexdigest(),
                  sample_rate=args.rate, engine="FluidSynth", performance=str(performance_path) if data else None)
    if data:
        report["performance_sha256"] = hashlib.sha256(performance_path.read_bytes()).hexdigest()
        report["canonical_lmms_sha256"] = data["source_sha256"]
        actual_tempos = []
        tick = 0
        for message in mido.merge_tracks(mid.tracks):
            tick += message.time
            if message.type == "set_tempo":
                actual_tempos.append((round(tick*TICKS/mid.ticks_per_beat, 6), message.tempo))
        expected_tempos = [(t, int(60_000_000/bpm)) for t, bpm in tempo_changes(data)]
        if actual_tempos != expected_tempos:
            raise ValueError("Score tempo map differs from performance sidecar; update or omit the sidecar")
        report["tempo_changes"] = len(actual_tempos)
        report.update(apply_velocities(mid, data))
        actual = Counter(e[:4] for e in events(mid))
        expected = Counter(e[:4] for e in expected_events(data))
        report.update(missing_source_events=sum((expected-actual).values()),
                      added_score_events=sum((actual-expected).values()))
    mid.save(midi_path)
    channels = sorted({e[0] for e in events(mid)})
    stems = []
    groups = [(t["midi_channels"], t) for t in data["tracks"]] if data else [([c], None) for c in channels]
    covered = {c for group, _ in groups for c in group}
    groups.extend(([c], None) for c in channels if c not in covered)
    for group, track_data in groups:
        if not set(group) & set(channels):
            continue
        stem_mid = mido.MidiFile(type=mid.type, ticks_per_beat=mid.ticks_per_beat)
        for track in mid.tracks:
            target = mido.MidiTrack()
            pending = 0
            for message in track:
                pending += message.time
                if not hasattr(message, "channel") or message.channel in group:
                    target.append(message.copy(time=pending))
                    pending = 0
            stem_mid.tracks.append(target)
        stem_path = work / f"channels-{'-'.join(map(str, group))}.mid"
        stem_mid.save(stem_path)
        wav_path = stem_path.with_suffix(".wav")
        run([tool("fluidsynth"), "-ni", "-F", wav_path, "-T", "wav", "-O", "float", "-r", str(args.rate),
             "-g", "0.4", "-R", "0", "-C", "0", font.resolve(), stem_path],
            stem_path.with_suffix(".fluidsynth.log"))
        samples, rate = sf.read(wav_path, dtype="float32", always_2d=True)
        if rate != args.rate:
            raise ValueError("Unexpected FluidSynth sample rate")
        if track_data is not None:
            samples *= envelope(data, track_data, len(samples), rate)[:, None]
        stems.append(samples)
    if not stems:
        raise ValueError("No sounding notes to render")
    mix = np.zeros((max(len(s) for s in stems), 2), dtype=np.float32)
    for stem in stems:
        mix[:len(stem)] += stem
    peak = float(np.max(np.abs(mix)))
    gain = min(1.0, 0.98/peak) if peak else 1.0
    mix *= gain
    output.parent.mkdir(parents=True, exist_ok=True)
    sf.write(output, mix, args.rate, subtype="PCM_24")
    report.update(duration_seconds=len(mix)/args.rate, notes=len(events(mid)),
                  peak_before_gain=peak, clipping_prevention_gain=gain)
    save_json(output.with_suffix(".render.json"), report)
    print(json.dumps(report, indent=2))
    print(f"Audio: {output}")


def main():
    parser = argparse.ArgumentParser(description="LilyPond composition, LMMS import, and offline piano audio")
    commands = parser.add_subparsers(dest="command", required=True)
    imp = commands.add_parser("import-lmms")
    imp.add_argument("source")
    imp.add_argument("-o", "--output", required=True)
    imp.set_defaults(func=import_lmms)
    audio = commands.add_parser("render")
    audio.add_argument("source", help="LilyPond or MIDI file")
    audio.add_argument("-o", "--output", required=True)
    audio.add_argument("--soundfont", default="/usr/share/sounds/sf2/TimGM6mb.sf2")
    audio.add_argument("--performance", help="LMMS note-velocity and volume-automation sidecar")
    audio.add_argument("--rate", type=int, default=48000)
    audio.set_defaults(func=render)
    xml = commands.add_parser("import-musicxml")
    xml.add_argument("source")
    xml.add_argument("-o", "--output", required=True)
    xml.set_defaults(func=import_xml)
    args = parser.parse_args()
    try:
        args.func(args)
    except (ValueError, OSError, subprocess.TimeoutExpired) as exc:
        parser.exit(1, f"Error: {exc}\n")


def import_xml(args):
    output = Path(args.output)
    if output.exists():
        raise ValueError("Import destination already exists")
    output.parent.mkdir(parents=True, exist_ok=True)
    run([tool("musicxml2ly"), "--midi", "--absolute", "--output", output, Path(args.source).resolve()],
        ROOT / "build" / f"{output.stem}.musicxml2ly.log")
    print(output)
