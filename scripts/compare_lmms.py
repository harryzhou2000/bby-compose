"""Compare the native and direct sfizz hosts on the same saved performances."""
import argparse
from collections import Counter
import json
from pathlib import Path
from multiprocessing import get_context

import mido
import numpy as np
import soundfile as sf

from bby_compose.a1_piano import stereo_room
from bby_compose.cli import save_json
from bby_compose.lmms_performance import (
    BLOCK, dispatched, grid, piano_excerpt, queues_on_grid, render_native, verify_trace, write_project,
)
from bby_compose.orchestra import Part, RATE, VPO, play, sampler_log
from bby_compose.production import ROOT, sha256
from bby_compose.sfizz import LIBRARY


def replay(text, parts):
    queues = {n: [] for n in parts}
    for name, frame, kind, key, value in dispatched(text):
        if kind == 'cc':
            msg = mido.Message('control_change', control=key, value=value)
        else:
            msg = mido.Message('note_' + kind, note=key, velocity=value)
        queues[name].append((frame, msg))
    return queues


def direct(folder, parts, queues, frames):
    # The serial LMMS mixer visits instruments in reverse insertion order.
    # Use the same order for sfizz's shared random draws across VPO patches.
    folder.mkdir()
    with sampler_log(folder / 'sfizz.log'):
        data, report = play(dict(reversed(parts.items())), queues, frames, folder,
                            block_size=BLOCK)
    save_json(folder / 'parts.json', report)
    sf.write(folder / 'dry.wav', data, RATE, subtype='FLOAT')


def difference(a, b):
    a, b = a.astype(float), b.astype(float)
    power = np.mean(a ** 2)
    return dict(correlation=float(np.corrcoef(a.ravel(), b.ravel())[0, 1]),
                rms_change_db=float(10 * np.log10(np.mean(b ** 2) / power)),
                relative_residual_db=float(10 * np.log10(max(np.mean((b - a) ** 2) / power, 1e-32))),
                max_abs=float(np.max(abs(b - a))))


def controls_off(folder, parts, tracks, tempos, end, omit, trace, native, width, wet, gain, n):
    """Change only the named automation lanes. Check every remaining dispatch."""
    tag = 'without-' + '-'.join(map(str, omit))
    project = folder / (tag + '.mmp')
    reduced = {name: (notes, {c: p for c, p in controls.items() if c not in omit})
               for name, (notes, controls) in tracks.items()}
    write_project(project, parts, reduced, tempos, end)
    data, log = render_native(folder / tag, project)
    kept = [e for e in dispatched(trace) if e[2] != 'cc' or e[3] not in omit]
    if (kept != list(dispatched(log)) or log.count('active_voices=0') != len(parts)
            or np.any(data[n:])):
        raise ValueError(f'Unmatched control experiment: {tag}')
    audio = stereo_room(np.pad(data[:n], ((0, RATE * 3 // 2), (0, 0))), width=width, wet=wet)
    if np.max(abs(audio)) * gain >= 1:
        raise ValueError(f'Control experiment would clip: {tag}')
    sf.write(folder / (tag + '.wav'), audio * gain, RATE, subtype='PCM_24')
    return dict(omit=omit, remaining_dispatches=len(kept), dry=difference(native, data))


def compare(folder, midi, parts, width, wet, *, omissions=()):
    tracks, tempos, end, moved = grid(midi, parts)
    queues, frames = queues_on_grid(tracks, tempos, end, parts)
    folder.mkdir(parents=True)
    project = folder / 'project.mmp'
    write_project(project, parts, tracks, tempos, end)
    midi.save(folder / 'performance.midi')
    native, log = render_native(folder / 'lmms', project)
    events = verify_trace(log, queues)
    if any(v['max_error_frames'] > (64 if k == 'off' else 2) for k, v in events.items()):
        raise ValueError(f'Unexpected MIDI scheduling error: {events}')
    # sfizz's random generator is process-global. Start both takes from a
    # fresh process and use the captured timings only in the diagnostic pass.
    with get_context('spawn').Pool(1, maxtasksperchild=1) as pool:
        pool.apply(direct, (folder / 'python', parts, queues, frames))
        pool.apply(direct, (folder / 'replay', parts, replay(log, parts), frames))
    reference, _ = sf.read(folder / 'python/dry.wav', dtype='float32')
    check, _ = sf.read(folder / 'replay/dry.wav', dtype='float32')
    n = max(len(reference), len(check))
    if len(native) < n or np.any(native[n:]):
        raise ValueError('Native render length or tail differs unexpectedly')
    a = np.pad(reference, ((0, n - len(reference)), (0, 0)))
    b = native[:n]
    diagnostic = difference(np.pad(check, ((0, n - len(check)), (0, 0))), b)
    if diagnostic['relative_residual_db'] > -90:
        raise ValueError(f'LMMS dispatch replay mismatch: {diagnostic}')
    dry = difference(a, b)
    a, b = [stereo_room(np.pad(x, ((0, RATE * 3 // 2), (0, 0))), width=width, wet=wet)
            for x in (a, b)]
    gain = 10 ** (-1.3 / 20) / max(np.max(abs(a)), np.max(abs(b)))
    for label, audio in [('python', a), ('lmms', b)]:
        sf.write(folder / f'{label}.wav', audio * gain, RATE, subtype='PCM_24')
    counts = Counter(cc for _, controls in tracks.values() for cc in controls)
    summary = dict(rate=RATE, block=BLOCK, tracks=len(parts), grid_ticks_per_quarter=48,
                   tempo_bpm=tempos, moved_to_grid=moved, cc_lanes=counts,
                   keyswitches=sum(len(p.switches) for p in parts.values()), events=events,
                   project_sha256=sha256(project), performance_sha256=sha256(folder / 'performance.midi'),
                   sfizz_sha256=sha256(LIBRARY), lmms_sha256=sha256(ROOT / '.tools/lmms-app/lmms'),
                   adapter_sha256=sha256(ROOT / '.tools/lmms-plugin-dir/libbbysfizz.so'),
                   dry=dry, trace_replay=diagnostic, room=wet, width=width,
                   common_gain_db=float(20 * np.log10(gain)), mix=difference(a, b),
                   seconds=len(a) / RATE)
    summary['controls_off'] = [
        controls_off(folder, parts, tracks, tempos, end, omit, log, native, width, wet, gain, n)
        for omit in omissions
    ]
    save_json(folder / 'comparison.json', summary)
    print(folder, events, summary['mix'], flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('-o', '--output', type=Path, required=True, help='fresh output folder')
    parser.add_argument('--piano', type=Path, default=ROOT / 'build/bby_a1_signal')
    parser.add_argument('--orchestra', type=Path, default=ROOT / 'build/orchestra/take2')
    parser.add_argument('--controls', action='store_true',
                        help='also render LMMS with individual pedal or wheel curves omitted')
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True)
    piano = mido.MidiFile(args.piano / 'signal-performance.midi')
    patch = (args.piano / 'instrument/A1-Studio.sfz').resolve(strict=True)
    for label, first, last in [('con-moto', 72, 75), ('prelude', 1, 8)]:
        omissions = [(64, 66), (64,), (66,)] if args.controls and label == 'con-moto' else []
        compare(output / label, piano_excerpt(piano, first, last), {'Piano': Part(str(patch))},
                .54, .295, omissions=omissions)

    report = json.loads((args.orchestra / 'render.json').read_text())
    performance = args.orchestra / 'performance.midi'
    mapping = ROOT / report['mapping']
    if (sha256(performance) != report['performance_sha256'] or
            sha256(mapping) != report['mapping_sha256']):
        raise ValueError('Orchestra performance or mapping changed')
    parts = {n: Part(**p) for n, p in json.loads(mapping.read_text())['parts'].items()}
    for name, part in parts.items():
        if sha256(VPO / part.sfz) != report['parts'][name]['sfz_sha256']:
            raise ValueError(f'Changed VPO patch for {name}')
    compare(output / 'breakwater', mido.MidiFile(performance), parts, 1, report['room'],
            omissions=[(1,)] if args.controls else [])


if __name__ == '__main__':
    main()
