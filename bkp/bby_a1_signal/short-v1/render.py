"""Engrave and play Signal and Answer with the A1 studio piano."""
from collections import Counter, defaultdict
from pathlib import Path
import json
import subprocess
import sys
import xml.etree.ElementTree as ET

import mido
import numpy as np
import soundfile as sf

from bby_compose.a1_piano import encode, instrument, stereo_room
from bby_compose.cli import events, tool
from bby_compose.lmms import extract
from bby_compose.production import ROOT
from bby_compose.timing import tempo_changes

SCORE = Path(__file__).with_name('bby_a1_signal.ly').resolve()
WORK = ROOT / 'build/bby_a1_signal-short-v1'
DRY = WORK / 'signal-short-v1-native.wav'
OUTPUT = WORK / 'bby_a1-signal-and-answer.wav'


def touch(hand, tick, key, top, velocity):
    """Balance piano voices without moving any written attacks."""
    bar, pos = divmod(tick, 192)
    bar += 1
    # Dynamics come from the engraved part. Use the singing upper note of
    # each chord and let the answering hand come through in its own register.
    value = np.interp(velocity, [55, 69, 77, 86, 95, 101, 121, 127],
                      [28, 43, 53, 65, 76, 82, 93, 98])
    if key != top:
        value *= .79 if hand == 0 else .88
    if hand == 1:
        if 45 <= bar <= 50:
            value *= 1.07
        elif bar <= 8:
            value *= .69
        elif 37 <= bar <= 44:
            value *= .72 if bar < 43 else .85
        elif bar in (11, 18, 27, 30, 32) and pos < 144:
            value *= .82
        elif 53 <= bar <= 63:
            value *= .86 if pos % 96 == 0 else .72
        else:
            value *= .92 if pos % 96 == 0 else .78
    elif bar <= 7:
        value *= 1.20 if pos % 48 == 0 else 1.06
    elif 45 <= bar <= 50:
        value *= .80
    elif 37 <= bar <= 44:
        value *= 1.12
    # The first call grows into the E-flat, then backs away for the answer.
    if hand == 0 and 9 <= bar <= 16:
        value *= {9: 1.02, 10: .95, 11: .96, 12: 1.02, 13: 1.10, 14: 1., 15: .96, 16: .98}[bar]
    if bar == 64:
        value *= {0: 1., 12: .92, 24: .96, 48: 1., 72: 1.08}[pos]
    return min(127, max(1, round(value)))


def prepare(piano):
    WORK.mkdir(parents=True, exist_ok=True)
    subprocess.run([tool('lilypond'), '-dno-point-and-click', '-o', str(WORK / 'signal'),
                    str(SCORE)], check=True)
    midi = mido.MidiFile(WORK / 'signal.midi')
    tempos = []
    absolute = 0
    for msg in mido.merge_tracks(midi.tracks):
        absolute += msg.time
        if msg.type == 'set_tempo':
            tempos.append((round(absolute * 48 / midi.ticks_per_beat), round(60_000_000 / msg.tempo)))
    assert absolute == 64 * 4 * midi.ticks_per_beat
    assert tempos == [(0, 120), (8*192, 180), (36*192, 120), (42*192, 132), (44*192, 144)]
    groups = defaultdict(list)
    for hand, t, note, duration, v in events(midi):
        if hand not in (0, 1) or t != round(t) or not 21 <= note <= 108:
            raise ValueError(f'Unexpected piano event {hand}, {t}, {note}')
        # Only the articulated releases need rounding to LMMS's 48 PPQ grid.
        groups[hand, int(t)].append((note, round(duration), v))

    project = ET.Element('lmms-project', type='song', version='1.0', creatorversion='1.2.2', creator='LMMS')
    head = ET.SubElement(project, 'head', masterpitch='0', mastervol='100',
                         timesig_numerator='4', timesig_denominator='4')
    ET.SubElement(head, 'bpm', value=str(tempos[0][1]), id='9001', scale_type='linear')
    container = ET.SubElement(ET.SubElement(project, 'song'), 'trackcontainer')
    expected = []
    held = {}
    spans = [0, 0]
    for hand, name in enumerate(['Right', 'Left']):
        track = ET.SubElement(container, 'track', type='0', muted='0', solo='0', name=name)
        inst = ET.SubElement(track, 'instrumenttrack', fxch='0', basenote='57', usemasterpitch='1',
                             pan='0', pitch='0', vol='80')
        ET.SubElement(inst, 'midiport', basevelocity='100', readable='0', writable='0')
        ET.SubElement(inst, 'fxchain', enabled='0', numofeffects='0')
        plugin = ET.SubElement(inst, 'instrument', name='bbysfizz')
        ET.SubElement(plugin, 'bbysfizz', file=str(piano))
        pattern = ET.SubElement(track, 'pattern', type='1', muted='0', pos='0',
                                steps='16', len=str(64*192), name=name)
        for h, tick in sorted(groups):
            if hand != h:
                continue
            chord = sorted(groups[h, tick])
            top = chord[-1][0]
            spans[h] = max(spans[h], top - chord[0][0])
            for key, length, velocity in chord:
                v = touch(hand, tick, key, top, velocity)
                if held.get((hand, key), 0) > tick:
                    raise ValueError(f'Overlapping key {key} at {tick}')
                held[hand, key] = tick + length
                ET.SubElement(pattern, 'note', key=str(key), pos=str(tick), len=str(length),
                              pan='0', vol=str(v))
                expected.append((name, tick, key, length, v))
    automation = ET.SubElement(container, 'track', type='5', muted='0', solo='0', name='Tempo')
    ET.SubElement(automation, 'automationtrack')
    pattern = ET.SubElement(automation, 'automationpattern', pos='0', len=str(64*192), prog='0', mute='0')
    for tick, bpm in tempos:
        ET.SubElement(pattern, 'time', pos=str(tick), value=str(bpm))
    ET.SubElement(pattern, 'object', id='9001')
    path = WORK / 'signal.mmp'
    ET.indent(project)
    ET.ElementTree(project).write(path, encoding='utf-8', xml_declaration=True)
    parsed = extract(path)
    notes = [(t['name'], n['tick'], n['pitch'], n['duration'], n['velocity'])
             for t in parsed['tracks'] for n in t['notes']]
    if Counter(notes) != Counter(expected) or tempo_changes(parsed) != tempos:
        raise ValueError('Native playback differs from the piano performance')
    if max(spans) > 12:
        raise ValueError('Check octave limits on struck chords')
    print(f'{len(notes)} notes, maximum chord spans {spans}, {len(tempos)} tempi', flush=True)
    return path


def master():
    report = json.loads(DRY.with_suffix('.render.json').read_text())
    if report['unsupported_opcodes'] or any(t['active_voices'] for t in report['native_events']):
        raise RuntimeError('Check native instrument and voice diagnostics before mastering')
    played, rate = sf.read(DRY, dtype='float32')
    if rate != 48000:
        raise ValueError('Expected a 48 kHz render')
    audio = stereo_room(np.pad(played, ((0, rate), (0, 0))), width=.50, wet=.235)
    encode(audio, OUTPUT, 'BBY A1 · Signal and Answer')


if __name__ == '__main__':
    sfz = instrument(WORK / 'instrument')
    source = prepare(sfz)
    subprocess.run([sys.executable, '-m', 'bby_compose.production', str(source),
                    '--sfz', str(sfz), '-o', str(DRY)], cwd=ROOT, check=True)
    master()
