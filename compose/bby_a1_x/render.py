"""Render the editable LilyPond edition through the existing Piano in 162 engine.

Run from the repository root: uv run python compose/bby_a1_x/render.py
The LMMS project is a disposable build artifact, never a second score authority.
"""
from collections import Counter
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import xml.etree.ElementTree as ET

import mido

from bby_compose.cli import apply_velocities, compile_midi, events, expected_events
from bby_compose.lmms import extract
from bby_compose.timing import tempo_changes
from continuous_profile import build_profile
from validate_profile import validate_profile

ROOT = Path(__file__).resolve().parents[2]
SCORE = Path(__file__).with_name('bby_a1_x.ly')
PERFORMANCE = SCORE.with_suffix('.performance.json')
WORK = ROOT / 'build/bby_a1_x-continuous-v5'
WAV = ROOT / 'build/audio/bby_a1_x-continuous-v5.wav'


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    WORK.mkdir(parents=True, exist_ok=True)
    score_hash, performance_hash = digest(SCORE), digest(PERFORMANCE)
    data = json.loads(PERFORMANCE.read_text())
    midi_path = WORK / 'bby_a1_x.midi'
    compile_midi(SCORE, midi_path)
    midi = mido.MidiFile(midi_path)
    restored = apply_velocities(midi, data)
    midi.save(midi_path)
    actual = events(midi)
    if any(message.type == 'control_change' and message.control == 64 and message.value >= 64
           for track in midi.tracks for message in track):
        raise ValueError('This arrangement-specific instrument has no pedal-down main bank')
    expected = expected_events(data)
    missing = Counter(e[:4] for e in expected) - Counter(e[:4] for e in actual)
    added = Counter(e[:4] for e in actual) - Counter(e[:4] for e in expected)
    if missing or added:
        raise ValueError('Update the performance sidecar for changed score notes before rendering')
    if any(t != round(t) or d != round(d) for _, t, _, d, _ in actual):
        raise ValueError('Score needs finer timing than the native LMMS 48-tick grid')
    # Read tempo from the newly compiled score, never stale sidecar automation.
    tempos = []
    tick = 0
    for message in mido.merge_tracks(midi.tracks):
        tick += message.time
        if message.type == 'set_tempo':
            position = tick * 48 / midi.ticks_per_beat
            bpm = round(60_000_000 / message.tempo)
            if position != round(position) or abs(60_000_000/message.tempo-bpm) > .002:
                raise ValueError('Native renderer requires integer-BPM, integer-tick tempo changes')
            tempos.append((round(position), bpm))
    if not tempos or tempos[0][0] != 0:
        raise ValueError('Score must declare its opening tempo')
    end = max(t+d for _, t, _, d, _ in actual)
    sfz = build_profile(actual)
    sample_audit = validate_profile(sfz, WORK / "sample-trigger-audit.json")
    # Each part has a neutral equal gain; all expressive balance is in touch.
    root = ET.Element('lmms-project', type='song', version='1.0',
                      creatorversion='1.2.2', creator='LMMS')
    head = ET.SubElement(root, 'head', masterpitch='0', mastervol='100',
                         timesig_numerator='4', timesig_denominator='4')
    ET.SubElement(head, 'bpm', value=str(tempos[0][1]), id='9001', scale_type='linear')
    container = ET.SubElement(ET.SubElement(root, 'song'), 'trackcontainer')
    channels = {c for t in data['tracks'] for c in t['midi_channels']}
    if {e[0] for e in actual} - channels:
        raise ValueError('New MIDI staff needs a part mapping in the performance sidecar')
    native_expected = []
    for part in data['tracks']:
        track = ET.SubElement(container, 'track', type='0', muted='0', solo='0', name=part['name'])
        instrument = ET.SubElement(track, 'instrumenttrack', fxch='0', pitchrange='1',
                                   basenote='57', usemasterpitch='1', pan='0', pitch='0',
                                   vol=str(part['initial_volume']))
        ET.SubElement(instrument, 'midiport', basevelocity='100', readable='0', writable='0',
                      outputchannel='1', inputchannel='0', fixedoutputvelocity='-1',
                      fixedinputvelocity='-1', fixedoutputnote='-1')
        ET.SubElement(instrument, 'fxchain', enabled='0', numofeffects='0')
        plugin = ET.SubElement(instrument, 'instrument', name='bbysfizz')
        ET.SubElement(plugin, 'bbysfizz', file=str(sfz))
        pattern = ET.SubElement(track, 'pattern', type='1', muted='0', pos='0', steps='16',
                                len=str((int(end)+191)//192*192), name=part['name'])
        # LMMS's playback scan expects time-ordered notes, even when LilyPond
        # used several independent MIDI channels for overlapping score voices.
        for channel, tick, pitch, duration, velocity in sorted(actual, key=lambda e:(e[1],e[2],e[3],e[0])):
            if channel not in part['midi_channels']:
                continue
            # LMMS 1.2.2 loads note volume with QString::toInt(). With a base
            # velocity of 100, an integer note volume is the exact MIDI velocity.
            ET.SubElement(pattern, 'note', key=str(pitch), pos=str(round(tick)),
                          len=str(round(duration)), pan='0',
                          vol=str(velocity))
            native_expected.append((part['name'],round(tick),pitch,round(duration),velocity))
    automation = ET.SubElement(container, 'track', type='5', muted='0', solo='0', name='Tempo')
    ET.SubElement(automation, 'automationtrack')
    pattern = ET.SubElement(automation, 'automationpattern', pos='0', len=str(round(end)+192),
                            prog='0', mute='0', name='Score tempo')
    for tick, bpm in tempos:
        ET.SubElement(pattern, 'time', pos=str(tick), value=str(bpm))
    ET.SubElement(pattern, 'object', id='9001')
    ET.indent(root)
    project = WORK / 'bby_a1_x.mmp'
    ET.ElementTree(root).write(project, encoding='utf-8', xml_declaration=True)
    native = extract(project)
    native_actual = [(t['name'],n['tick'],n['pitch'],n['duration'],n['velocity'])
                     for t in native['tracks'] for n in t['notes']]
    if Counter(native_actual) != Counter(native_expected):
        raise ValueError('LilyPond-to-LMMS note/velocity conversion mismatch')
    if tempo_changes(native) != tempos:
        raise ValueError('LilyPond-to-LMMS tempo conversion mismatch')
    audit = dict(score_sha256=score_hash, performance_sha256=performance_hash,
                 midi_sha256=digest(midi_path), note_count=len(actual),
                 score_sidecar_missing_notes=sum(missing.values()),
                 score_sidecar_added_notes=sum(added.values()),
                 native_note_pitch_time_duration_velocity_match=True,
                 native_tempo_match=True, tempo_changes=len(tempos), **restored)
    (WORK/'score-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
    print(json.dumps(audit,indent=2), flush=True)
    subprocess.run([sys.executable,'-m','bby_compose.production',str(project),
                    '--sfz',str(sfz),'-o',str(WAV)],cwd=ROOT,check=True)
    subprocess.run(['ffmpeg','-nostdin','-y','-v','error','-i',str(WAV),
                    '-c:a','libmp3lame','-b:a','320k','-metadata','title=BBY A1 X - Continuous v5',
                    '-metadata','comment=Refined phrasing and continuous attack blends; predominantly mp to mf',
                    str(WAV.with_suffix('.mp3'))],check=True)
    if (digest(SCORE),digest(PERFORMANCE)) != (score_hash,performance_hash):
        raise ValueError('Score or touch changed during rendering; rerender the current revision')
    report = json.loads(WAV.with_suffix('.render.json').read_text())
    if any(s['active_voices'] for s in report['native_events']):
        raise ValueError('Instrument voices remained active after the tail')
    if report['unsupported_opcodes']:
        raise ValueError('Unsupported SFZ opcodes in this render')
    report['score_validation']=audit
    report['sample_trigger_validation']=sample_audit
    report['instrument_manifest'] = str(sfz.with_name('manifest.json'))
    report['instrument_manifest_sha256'] = digest(sfz.with_name('manifest.json'))
    report['listening_status']='Intermediate samples approved; v5 fixes confirmed missing attacks; full v5 performance pending composer audition.'
    report['mp3_sha256']=digest(WAV.with_suffix('.mp3'))
    WAV.with_suffix('.render.json').write_text(json.dumps(report,indent=2)+'\n')
    SCORE.with_name('render-report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(f'Completed: {WAV} and {WAV.with_suffix(".mp3")}')


if __name__ == '__main__':
    main()
