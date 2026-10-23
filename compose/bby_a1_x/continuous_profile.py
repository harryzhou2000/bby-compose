"""Full-length, attack-matched sample blends for the current X performance.

The approved audition's waveform mixing is extended to every (key, velocity)
actually used by the compiled score. Rebuilding covers newly edited notes;
this is an arrangement-specific instrument, not a general keyboard preset.
"""
from collections import Counter
from pathlib import Path
import hashlib
import json
import math

import numpy as np
import soundfile as sf

from bby_compose.production import sha256

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / 'instruments/piano-in-162/sfz-custom'
DESTINATION = ROOT / 'build/instruments/bby_a1_x-continuous-v8'
LAYERS = ['pianissimo', 'piano', 'mezzopiano', 'mezzoforte', 'forte']
# The broad central range is exclusively mp--mf. Higher velocities retain mf
# until 78; only the final crest reaches a small amount of the forte recording.
ANCHORS = [(1, 0), (8, 1), (18, 2), (60, 3), (78, 3), (112, 4), (127, 4)]


def blend(velocity):
    if not 1 <= velocity <= 127:
        raise ValueError(f'Invalid MIDI velocity {velocity}')
    for (lo, a), (hi, b) in zip(ANCHORS, ANCHORS[1:]):
        if lo <= velocity <= hi:
            t = (velocity-lo)/(hi-lo)
            t = t*t*(3-2*t)  # Smooth slopes at the recorded-layer anchors.
            if a == b or t == 0:
                return a, a, 0.
            if t == 1:
                return b, b, 0.
            return a, b, t
    raise AssertionError('Uncovered velocity')


def velocity_bounds(velocity):
    """Place integer MIDI velocities inside their zones, away from float edges.

    This sfizz build normalizes note-ons and parsed SFZ bounds with slightly
    different rounding. Exact lovel=v can miss v (or select v-1). sfizz's
    kFillGap expands hivel <=126 by one MIDI unit, so these SFZ values give
    effective half-step bins [v-.5, v+.5), with the top bin capped at 127.
    """
    if not 1 <= velocity <= 127:
        raise ValueError(f'Invalid MIDI velocity {velocity}')
    return velocity - .5, velocity - .5 if velocity < 127 else 127.


def build_profile(events):
    pairs = sorted({(pitch, velocity) for _, _, pitch, _, velocity in events})
    if any(not 21 <= key <= 108 for key, _ in pairs):
        raise ValueError('Piano in 162 supports MIDI keys 21--108')
    metadata = json.loads((SOURCE/'manifest.json').read_text())
    samples = {(Path(s['file']).stem.rsplit('-', 1)[0],
                int(Path(s['file']).stem.rsplit('-', 1)[1])): s for s in metadata['samples']}
    signature = hashlib.sha256(json.dumps(dict(pairs=pairs, anchors=ANCHORS,
        script=sha256(Path(__file__)), source=sha256(SOURCE/'manifest.json')),
        sort_keys=True).encode()).hexdigest()
    manifest_path = DESTINATION/'manifest.json'
    sfz = DESTINATION/'PianoIn162-Continuous.sfz'
    if manifest_path.exists() and sfz.exists():
        prior = json.loads(manifest_path.read_text())
        if prior.get('build_signature') == signature and prior['sfz_sha256'] == sha256(sfz):
            if all(sha256(DESTINATION/s['file']) == s['sha256'] for s in prior['samples']):
                if all(sha256(SOURCE/s['file']) == s['sha256'] for s in prior['sources']):
                    return sfz
    DESTINATION.mkdir(parents=True, exist_ok=True)
    (DESTINATION/'samples').mkdir(exist_ok=True)
    banks = {}
    source_rows = {}
    worst_bound = 0.
    window = round(.25*44100)
    for key in sorted({k for k, _ in pairs}):
        arrays = []
        for layer in LAYERS:
            m = samples[f'close-{layer}', key]
            path = SOURCE/m['file']
            if sha256(path) != m['sha256']:
                raise ValueError(f'Source checksum changed: {path}')
            x, rate = sf.read(path, dtype='float64', always_2d=True)
            if rate != 44100 or x.shape[1] != 2 or not np.isfinite(x).all():
                raise ValueError(f'Invalid source: {path}')
            arrays.append(x[m['start']:])
            source_rows[m['file']] = m
        rms = [float(np.sqrt(np.mean(x[:window]**2))) for x in arrays]
        if min(rms) <= 1e-8:
            raise ValueError(f'Silent attack at key {key}')
        target = math.sqrt(rms[2]*rms[3])
        arrays = [x*(target/r) for x, r in zip(arrays, rms)]
        # Conservative bound across ALL blend weights, not just today's notes.
        # Use one global headroom gain, preserving relative register levels.
        for a, b in zip(arrays, arrays[1:]):
            rho = float(np.mean(a[:window]*b[:window]) / target**2)
            minimum_rms_ratio = math.sqrt(max(1e-8, (1+rho)/2))
            worst_bound = max(worst_bound, max(np.max(np.abs(a)), np.max(np.abs(b)))/minimum_rms_ratio)
        banks[key] = arrays, target
    common = min(1., 10**(-3/20)/worst_bound)
    lines = ['// bby_a1_x continuous-v8: full-length derived attacks; source recordings unchanged.',
             '// Generated for the compiled score; no sustain-pedal controller support.',
             '<global> amp_veltrack=50 ampeg_release=0.65',
             '<group> locc64=0 hicc64=63']
    rows = []
    for key, velocity in pairs:
        a, b, weight = blend(velocity)
        arrays, target = banks[key]
        length = max(len(arrays[a]), len(arrays[b]))
        mixed = np.zeros((length, 2))
        mixed[:len(arrays[a])] += (1-weight)*arrays[a]
        mixed[:len(arrays[b])] += weight*arrays[b]
        normalization = target/float(np.sqrt(np.mean(mixed[:window]**2)))
        mixed *= normalization*common
        if not np.isfinite(mixed).all() or np.max(np.abs(mixed)) > 10**(-3/20)+1e-9:
            raise ValueError('Derived sample is nonfinite or exceeds headroom')
        sample = DESTINATION/'samples'/f'close-{key:03}-v{velocity:03}.wav'
        sf.write(sample, mixed, 44100, subtype='PCM_24')
        release = .28 if key < 48 else .38 if key < 60 else .50 if key < 72 else .60
        lo, hi = velocity_bounds(velocity)
        lines.append(f'<region> sample={sample} key={key} lovel={lo:g} hivel={hi:g} '
                     f'offset=0 loop_mode=no_loop ampeg_release={release}')
        rows.append(dict(key=key, velocity=velocity, lower=LAYERS[a], upper=LAYERS[b],
                         upper_amplitude_weight=weight, frames=length,
                         file=str(sample.relative_to(DESTINATION)), sha256=sha256(sample)))
    # Keep the audition's fixed mf colour but reduce its clouding of soft
    # accompaniment. The main attack gets no EQ or transient softening.
    lines.append('<group> lovel=1 hivel=127 locc64=0 hicc64=63 volume=-24 ampeg_attack=0.08 ampeg_release=0.65')
    for key in banks:
        m = samples['pedal-mezzoforte', key]
        path = SOURCE/m['file']
        if sha256(path) != m['sha256']:
            raise ValueError(f'Source checksum changed: {path}')
        source_rows[m['file']] = m
        # Match the main bank's common gain to keep the resonance/main ratio.
        lines.append(f"<region> sample={path} key={key} offset={m['start']+13230} "
                     f'volume={-24+20*math.log10(common):.9f} loop_mode=no_loop '
                     f'group={1000+key} note_polyphony=4 off_mode=normal off_time=0.15')
    sfz.write_text('\n'.join(lines)+'\n')
    counts = Counter('below_mp' if v < 18 else 'above_mf' if v > 78 else 'mp_to_mf'
                     for _, _, _, _, v in events)
    result = dict(profile='bby-a1-x-continuous-v8', build_signature=signature,
        edition=metadata['edition'], anchors=ANCHORS, layer_names=LAYERS,
        method='Smoothstep-weighted linear waveform blend; first 250 ms RMS matching before and after mixing; full post-offset source lengths',
        common_gain_db=20*math.log10(common), amp_veltrack=50,
        continuous_meaning='No abrupt recorded-layer switches; evaluated at MIDI 1 velocities 1--127, not infinite resolution or physical synthesis',
        coverage='Only key/velocity pairs used by the compiled score; rebuild after edits',
        velocity_boundaries='Half-step bins around integer MIDI velocities; compensate for sfizz hivel gap filling; validate through the loaded engine',
        note_counts=dict(counts), note_count=len(events), samples=rows,
        sources=list(source_rows.values()), sfz_sha256=sha256(sfz),
        main_release_seconds_by_key={'21-47': .28, '48-59': .38, '60-71': .50, '72-108': .60},
        resonance='Fixed mf pedal-down take, -24 dB plus common gain, skip 300 ms, attack 80 ms, release 0.65 s',
        limitations='No phase alignment or spectral morphing; no sustain CC64 support; full arrangement still needs listening')
    manifest_path.write_text(json.dumps(result, indent=2)+'\n')
    print(f'Built {len(rows)} full-length attack samples; note colours {dict(counts)}', flush=True)
    return sfz
