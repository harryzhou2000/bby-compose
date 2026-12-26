"""Write native LMMS songs from saved, already articulated 4/4 performances."""
from collections import Counter, defaultdict
from fractions import Fraction
import re
import subprocess
import xml.etree.ElementTree as ET

import mido
import numpy as np
import soundfile as sf

from .lmms import TICKS
from .orchestra import RATE, VPO, absolute
from .production import environment, render_command

BAR = 4 * TICKS
BLOCK = 256  # LMMS 1.2.2 render-only mixer period
CONTROLS = {1: 'Modulation', 64: 'Sustain', 66: 'Sostenuto'}


def piano_excerpt(midi, first, last):
    """Combine the two hands of Signal and Answer and one copy of the shared pedals."""
    if not 1 <= first <= last:
        raise ValueError('Expected an inclusive 4/4 bar range')
    ppq = midi.ticks_per_beat
    lo, hi = (first - 1) * 4 * ppq, last * 4 * ppq
    result = mido.MidiFile(ticks_per_beat=ppq)
    track = mido.MidiTrack()
    track.name = 'Piano'
    result.tracks.append(track)
    tempo = mido.MetaMessage('set_tempo', tempo=500000)
    previous = lo
    held, pedals = Counter(), {}
    for tick, msg in absolute(mido.merge_tracks(midi.tracks)):
        if tick >= hi:
            break
        if msg.type == 'set_tempo':
            if tick <= lo:
                tempo = msg
                continue
        elif msg.type == 'control_change' and msg.channel == 0 and msg.control in (64, 66):
            if tick < lo:
                pedals[msg.control] = msg.value
                continue
        elif msg.type in ('note_on', 'note_off'):
            if tick < lo:
                held[msg.note] += 1 if msg.type == 'note_on' and msg.velocity else -1
                continue
            msg = msg.copy(channel=0)
        else:
            continue
        track.append(msg.copy(time=tick - previous))
        previous = tick
    if any(held.values()) or any(v >= 64 for v in pedals.values()):
        raise ValueError('Choose a piano start with all keys and pedals up')
    track.insert(1, tempo.copy(time=0))
    track.append(mido.MetaMessage('end_of_track', time=hi - previous))
    return result


def grid(midi, parts):
    """Quantize absolute positions once for both hosts. Keep every distinct CC change."""
    if midi.type == 2 or midi.ticks_per_beat <= 0:
        raise ValueError('Expected synchronous PPQ MIDI')
    ppq = midi.ticks_per_beat
    tempos, tracks, moved = {0: 120}, {}, Counter()
    end = 0
    for track in midi.tracks:
        name = track.name.removesuffix(':')
        notes, controls, down = [], defaultdict(list), {}
        for tick, msg in absolute(track):
            pos = (tick * TICKS + ppq // 2) // ppq
            end = max(end, pos)
            if msg.type == 'set_tempo':
                bpm = round(60_000_000 / msg.tempo)
                if not 10 <= bpm <= RATE * 60 // (TICKS * BLOCK):
                    raise ValueError('Require at least one LMMS audio period per tick')
                tempos[pos] = bpm
            elif msg.type == 'time_signature' and (msg.numerator, msg.denominator) != (4, 4):
                raise ValueError('Expected 4/4')
            elif msg.is_meta or msg.type == 'program_change':
                continue
            elif msg.type == 'control_change' and msg.control in CONTROLS:
                points = controls[msg.control]
                if points and points[-1][1] == msg.value:
                    continue
                if points and points[-1][0] == pos:
                    raise ValueError(f'{name}: two CC{msg.control} values at grid tick {pos}')
                if pos * ppq != tick * TICKS:
                    moved[f'cc{msg.control}'] += 1
                points.append((pos, msg.value))
            elif msg.type == 'note_on' and msg.velocity:
                if msg.note in down or msg.note >= 108:
                    raise ValueError(f'{name}: overlapping or out-of-range key {msg.note}')
                down[msg.note] = pos, msg.velocity
                if pos * ppq != tick * TICKS:
                    moved['on'] += 1
            elif msg.type in ('note_on', 'note_off'):
                if msg.note not in down:
                    raise ValueError(f'{name}: missing attack for key {msg.note}')
                start, velocity = down.pop(msg.note)
                stop = max(pos, start + 1)
                if stop * ppq != tick * TICKS:
                    moved['off'] += 1
                notes.append((start, msg.note, stop - start, velocity))
                end = max(end, stop)
            else:
                raise ValueError(f'{name}: unsupported event {msg}')
        if down or any(controls[c] and controls[c][-1][1] >= 64 for c in (64, 66)):
            raise ValueError(f'{name}: unreleased notes or pedals')
        controls = {c: points for c, points in controls.items() if points}
        if notes or controls:
            if not notes or not name or name in tracks or name not in parts:
                raise ValueError(f'Expected one named, sounding track per part: {name!r}')
            tracks[name] = sorted(notes), controls
    if not tracks or tracks.keys() != parts.keys():
        raise ValueError('Mismatched performance and instrument names')
    return tracks, sorted(tempos.items()), end, dict(moved)


def automation(container, target, field, name, points, length):
    """Link a discrete LMMS automation pattern to its own instrument model."""
    identity = str(1000 + len(container))
    start = points[0][0]
    initial = points[0][1] if field == 'bpm' else -1
    ET.SubElement(target, field, id=identity, value=str(initial), scale_type='linear')
    lane = ET.SubElement(container, 'track', type='5', muted='0', solo='0', name=name)
    ET.SubElement(lane, 'automationtrack')
    pattern = ET.SubElement(lane, 'automationpattern', pos=str(start), len=str(length - start),
                            prog='0', mute='0', name=name)
    for tick, value in points:
        ET.SubElement(pattern, 'time', pos=str(tick - start), value=str(value))
    ET.SubElement(pattern, 'object', id=identity)


def write_project(path, parts, tracks, tempos, end, bank=VPO):
    root = ET.Element('multimedia-project', type='song', creator='LMMS',
                      creatorversion='1.2.2', version='1.0')
    head = ET.SubElement(root, 'head', mastervol='100', masterpitch='0',
                         timesig_numerator='4', timesig_denominator='4')
    container = ET.SubElement(ET.SubElement(root, 'song'), 'trackcontainer', type='song')
    bars = (end + BAR - 1) // BAR
    length = (bars + 4) * BAR
    if len(tempos) > 1:
        automation(container, head, 'bpm', 'Tempo', tempos, length)
    else:
        head.set('bpm', str(tempos[0][1]))
    for name, part in parts.items():
        notes, controls = tracks[name]
        track = ET.SubElement(container, 'track', type='0', name=name, muted='0', solo='0')
        # LMMS attenuates just the opposite channel. Invert that law to get
        # exactly the constant-power pair used by the direct renderer.
        left, right = map(float, part.balance())
        gain = max(left, right)
        if not 0 < gain <= 2:
            raise ValueError(f'{name}: balance exceeds the LMMS volume range')
        inst = ET.SubElement(track, 'instrumenttrack', vol=str(gain * 100),
                             pan=str((right - left) * 100 / gain), pitch='0', basenote='57',
                             usemasterpitch='1', fxch='0')
        ET.SubElement(inst, 'midiport', basevelocity='100', readable='0', writable='0',
                      fixedoutputvelocity='-1', fixedinputvelocity='-1', fixedoutputnote='-1')
        slot = ET.SubElement(inst, 'instrument', name='bbysfizz')
        state = ET.SubElement(slot, 'bbysfizz', file=str((bank / part.sfz).resolve(strict=True)))
        if part.switches:
            state.set('keyswitches', ','.join(str(k) for k in sorted({k for _, k in part.switches})))
        for cc, points in controls.items():
            automation(container, state, f'cc{cc}', f'{name} · {CONTROLS[cc]}', points, length)
        pattern = ET.SubElement(track, 'pattern', type='1', pos='0', len=str(bars * BAR),
                                steps=str(bars * 16), muted='0', name=name)
        for start, key, duration, velocity in notes:
            ET.SubElement(pattern, 'note', pos=str(start), key=str(key), len=str(duration),
                          vol=str(velocity), pan='0')
        ET.SubElement(track, 'pattern', type='1', pos=str(length - BAR), len=str(BAR),
                      steps='16', name='Tail')
    ET.indent(root)
    ET.ElementTree(root).write(path, encoding='utf-8', xml_declaration=True)


def queues_on_grid(tracks, tempos, end, parts):
    """Compute independent sample times from integer BPM, without using an LMMS trace."""
    changes = dict(tempos)
    frames, elapsed = [], Fraction()
    for tick in range(end + 1):
        if tick in changes:
            step = Fraction(RATE * 60, changes[tick] * TICKS)
        frames.append(round(elapsed))
        elapsed += step
    queues = {}
    for name, (notes, controls) in tracks.items():
        switches = {key for _, key in parts[name].switches}
        events = [(tick, 0, mido.MetaMessage('set_tempo', tempo=mido.bpm2tempo(bpm)))
                  for tick, bpm in tempos]
        for cc, points in controls.items():
            events.extend((tick, 1, mido.Message('control_change', control=cc, value=value))
                          for tick, value in points)
        for tick, key, length, velocity in notes:
            events.append((tick, 2 if key in switches else 4,
                           mido.Message('note_on', note=key, velocity=velocity)))
            events.append((tick + length, 3, mido.Message('note_off', note=key, velocity=0)))
        queues[name] = [(frames[t], msg) for t, _, msg in sorted(events, key=lambda e: e[:2])]
    return queues, frames[-1]


def render_native(folder, project):
    """Run the actual LMMS song engine. Keep an audit of dispatched sampler events."""
    folder.mkdir(parents=True, exist_ok=False)
    raw = folder / 'dry.wav'
    command = render_command(folder, project, raw, RATE)
    env = environment(folder)
    env.update(BBY_SFIZZ_TRACE='1', BBY_LMMS_SERIAL='1')
    log = folder / 'lmms.log'
    with log.open('w') as output:
        subprocess.run(command, env=env, stdout=output, stderr=subprocess.STDOUT,
                       check=True, timeout=3600)
    text = log.read_text(errors='replace')
    data, rate = sf.read(raw, dtype='float32', always_2d=True)
    if (rate != RATE or data.shape[1] != 2 or not np.isfinite(data).all()
            or np.max(abs(data)) < 1e-7 or np.any(data[-RATE:])):
        raise ValueError(f'Invalid, silent or truncated export: {log}')
    return data, text


def dispatched(text):
    """Parse only events actually sent by the adapter during playback."""
    pattern = r'BBY SFZ MIDI: track=(.*?); frame=(\d+); type=(\w+); key=(\d+); value=(\d+)'
    for name, frame, kind, key, value in re.findall(pattern, text):
        yield name, int(frame), kind, int(key), int(value)


def verify_trace(text, queues):
    """Verify part, key, velocity and CC sequences. Measure timing independently."""
    started = re.findall(r'BBY SFZ start: track=(.*?); block=(\d+); rate=(\d+)', text)
    finished = re.findall(r'BBY SFZ events: track=(.*?); .*?active_voices=(\d+)', text)
    if (text.count('BBY SFZ loaded:') != len(queues) or
            Counter(started) != Counter((n, str(BLOCK), str(RATE)) for n in queues) or
            Counter(finished) != Counter((n, '0') for n in queues)):
        raise ValueError('Missing instrument, incorrect mixer settings or unfinished playback')
    if set(re.findall(r'BBY SFZ unsupported opcodes: (.*)', text)) - {'group_label'}:
        raise ValueError('Unsupported SFZ opcodes')
    expected, actual = defaultdict(list), defaultdict(list)
    for name, events in queues.items():
        for frame, msg in events:
            if msg.type == 'control_change':
                expected[name, 'cc', msg.control].append((frame, msg.value))
            elif msg.type in ('note_on', 'note_off'):
                expected[name, msg.type[5:], msg.note].append((frame, msg.velocity))
    for name, frame, kind, key, value in dispatched(text):
        actual[name, kind, key].append((frame, value))
    if actual.keys() != expected.keys():
        raise ValueError('Missing or unexpected note or CC in LMMS trace')
    errors = defaultdict(list)
    for target, rows in expected.items():
        name, kind, key = target
        for (t, v), (at, value) in zip(rows, actual[target], strict=True):
            if v != value:
                raise ValueError(f'{target}: expected {v}, received {value}')
            errors[f'cc{key}' if kind == 'cc' else kind].append(abs(at - t))
    return {k: dict(count=len(v), max_error_frames=max(v)) for k, v in errors.items()}
