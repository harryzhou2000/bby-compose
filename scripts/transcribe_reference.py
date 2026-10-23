"""Transcribe separated pitched stems; retain evidence and seed editable LilyPond.

Run with tools/audio-transcription/.venv/bin/python. Never overwrites a score.
"""
from collections import defaultdict
from fractions import Fraction
from pathlib import Path
import argparse
import hashlib
import json

import librosa
import numpy as np
import onnxruntime as ort
from basic_pitch import FilenameSuffix, build_icassp_2022_model_path
from basic_pitch.inference import Model, predict


class CpuOnnxModel(Model):
    """Use Basic Pitch's ONNX interface with bounded CPU parallelism."""
    def __init__(self, path, threads):
        options = ort.SessionOptions()
        options.intra_op_num_threads = threads
        options.inter_op_num_threads = 1
        self.model_type = Model.MODEL_TYPES.ONNX
        self.model = ort.InferenceSession(str(path), sess_options=options,
                                         providers=['CPUExecutionProvider'])


def save(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n")


def pitch(number):
    name = ("c", "des", "d", "ees", "e", "f", "ges", "g", "aes", "a", "bes", "b")[number % 12]
    octave = number // 12 - 4
    return name + ("'" * octave if octave >= 0 else "," * -octave)


def duration(units):
    common = {1:'16', 2:'8', 3:'8.', 4:'4', 6:'4.', 8:'2', 12:'2.', 16:'1'}
    if units in common:
        return common[units]
    value = Fraction(units, 16)
    return f"1*{value.numerator}/{value.denominator}"


def lilypond(parts, bpm, offset, seconds, grid=None):
    """Greedy voices preserve quantized overlaps; no inferred orchestration."""
    def to_units(time):
        return (time-offset)*bpm/60*4 if grid is None else np.interp(time, grid, np.arange(len(grid))*4)

    def to_seconds(units):
        return offset+units*60/bpm/4 if grid is None else np.interp(units, np.arange(len(grid))*4, grid)

    finish = int(np.ceil(max(0, to_units(seconds))/16)) * 16
    lines = [r'\version "2.26.0"', r'\language "nederlands"',
             '% MACHINE DRAFT: review against reference.wav. Not an authoritative score.',
             '% Times quantized to sixteenths; raw unquantized events are in raw-notes.json.',
             f'% Reference time at score zero: {offset:.6f} seconds. Flat spellings are provisional.',
             r'\header { title = "Space Battleship Yamato — reference transcription"',
             '  subtitle = "Machine draft — KSM Anime / Star Blazers 2199 opening"',
             '  tagline = "Automatic transcription — requires review" }']
    tempo = [f'\\tempo 4 = {bpm}']
    if grid is not None:
        for gap in np.diff(grid):
            micros = round(float(gap)*1_000_000)
            tempo.extend([f'\\set Score.tempoWholesPerMinute = #(/ 15000000 {micros})', 's4'])
    lines.append('tempoMap = {\n  '+'\n  '.join(tempo)+'\n}')
    staves = []
    quantization = {}
    for name, events in parts.items():
        groups = defaultdict(set)
        errors = []
        for n in events:
            start = max(0, round(float(to_units(n['start']))))
            end = max(start+1, round(float(to_units(n['end']))))
            groups[(start, end)].add(n['pitch'])
            errors.append(abs(float(to_seconds(start))-n['start']))
        lanes, ends = [], []
        for (start, end), pitches in sorted(groups.items()):
            index = next((i for i, last in enumerate(ends) if last <= start), len(ends))
            if index == len(ends):
                lanes.append([])
                ends.append(0)
            if start > ends[index]:
                lanes[index].append('r'+duration(start-ends[index]))
            token = pitch(next(iter(pitches))) if len(pitches) == 1 else '<'+' '.join(pitch(p) for p in sorted(pitches))+'>'
            lanes[index].append(f'{token}{duration(end-start)} % reference {to_seconds(start):.3f}s; sixteenth {start}')
            ends[index] = end
        voices = []
        for i, lane in enumerate(lanes):
            if ends[i] < finish:
                lane.append('r'+duration(finish-ends[i]))
            ident = name + chr(65+i)
            lines.append(ident + ' = \\absolute {\n  ' + '\n  '.join(lane) + '\n}')
            voices.append('\\new Voice { \\'+ident+' }')
        instrument = {'vocals':'choir aahs', 'bass':'electric bass (finger)', 'other':'acoustic grand'}[name]
        clef = 'bass' if name == 'bass' else 'treble'
        if not staves:
            voices.append('{ \\tempoMap }')
        staves.append(f'\\new Staff \\with {{ instrumentName = "{name.title()} (draft)" midiInstrument = "{instrument}" }} {{ \\clef {clef} \\time 4/4 << '+' '.join(voices)+' >> }')
        quantization[name] = dict(notes=len(events), voices=len(lanes),
                                  onset_error_median_seconds=float(np.median(errors)),
                                  onset_error_max_seconds=float(max(errors)))
    lines.append('\\score {\n  <<\n    '+'\n    '.join(staves)+'\n  >>\n  \\midi {}\n}')
    return '\n\n'.join(lines)+'\n', quantization


def main():
    p = argparse.ArgumentParser(__doc__)
    p.add_argument('--stems', type=Path, required=True)
    p.add_argument('--output', type=Path, required=True)
    p.add_argument('--bpm', type=int, help='Override detected tempo map with a fixed BPM')
    p.add_argument('--offset', type=float, help='Seconds corresponding to score zero (fixed BPM only)')
    p.add_argument('--threads', type=int, default=4)
    args = p.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    score = args.output / 'reference.ly'
    if score.exists():
        raise SystemExit(f'Refusing to replace editable score {score}; use a new output directory')
    cache = args.output / 'analysis'
    cache.mkdir(exist_ok=True)
    drums, sr = librosa.load(args.stems/'drums.wav', sr=22050)
    estimated, beats = librosa.beat.beat_track(y=drums, sr=sr, trim=False)
    estimate = float(np.asarray(estimated).reshape(-1)[0])
    bpm = args.bpm or round(estimate)
    if bpm <= 0:
        raise SystemExit('No stable beat detected; pass --bpm explicitly')
    beat_times = librosa.frames_to_time(beats, sr=sr)
    grid = None
    offset = args.offset or 0
    if args.bpm is None:
        if args.offset is not None:
            raise SystemExit('--offset requires --bpm')
        if len(beat_times) < 4:
            raise SystemExit('Too few beats detected; pass --bpm explicitly')
        offset = float(beat_times[0]-np.median(np.diff(beat_times[:8])))
        grid = np.r_[offset, beat_times]
        while grid[-1] < len(drums)/sr+2:
            grid = np.r_[grid, grid[-1]+np.median(np.diff(beat_times[-8:]))]
    model_path = build_icassp_2022_model_path(FilenameSuffix.onnx)
    model = CpuOnnxModel(model_path, args.threads)
    parts = {}
    report = dict(beat_estimate_bpm=estimate, notation_bpm=bpm, offset_seconds=offset,
                  timing='detected beat tempo map' if grid is not None else 'fixed BPM',
                  beat_times_seconds=beat_times.tolist(),
                  score_quarter_times_seconds=None if grid is None else grid.tolist(),
                  model='Spotify Basic Pitch ICASSP 2022 ONNX',
                  model_sha256=hashlib.sha256(Path(model_path).read_bytes()).hexdigest(),
                  parameters=dict(onset_threshold=0.5, frame_threshold=0.3, minimum_note_length_ms=127.7),
                  limitations=['Not checked by listening.', 'Activations are not calibrated correctness probabilities.',
                               'Other is mixed accompaniment, not separate orchestral instruments.',
                               'Drums are audio-only; no kit transcription.',
                               'Sixteenth-note quantization, detected beats and 4/4 bar alignment are provisional.',
                               'No lyrics, articulation, key signature or orchestration inferred.'])
    for name in ('vocals', 'bass', 'other'):
        raw_path = cache / f'{name}.json'
        if raw_path.exists():
            parts[name] = json.loads(raw_path.read_text())
            continue
        output, midi, notes = predict(args.stems/f'{name}.wav', model,
                                     minimum_frequency=librosa.midi_to_hz(28 if name == 'bass' else 45),
                                     maximum_frequency=librosa.midi_to_hz(72 if name == 'bass' else 96))
        np.savez_compressed(cache/f'{name}.npz', **output)
        midi.write(str(cache/f'{name}.mid'))
        parts[name] = [dict(start=float(a), end=float(b), pitch=int(c), activation=float(d))
                       for a, b, c, d, *_ in notes]
        save(raw_path, parts[name])
        print(f'{name}: {len(notes)} raw note events', flush=True)
    save(args.output/'raw-notes.json', parts)
    text, quantization = lilypond(parts, bpm, offset, len(drums)/sr, grid)
    score.write_text(text)
    report['quantization'] = quantization
    report['duration_seconds'] = len(drums)/sr
    save(args.output/'analysis-report.json', report)
    print(f'Editable draft: {score}; estimated tempo {estimate:.3f}, notation tempo {bpm}', flush=True)


if __name__ == '__main__':
    main()
