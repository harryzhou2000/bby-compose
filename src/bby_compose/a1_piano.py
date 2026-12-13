"""Piano in 162 mapping for the A1 studio study and its concert variation."""
import json
from pathlib import Path

import numpy as np

from .production import ROOT, sha256


# Approximate difference in cents between sustained partials in bby_main.mp3
# and the old render. Leave uncertain low fundamentals alone.
TUNING = {43: 0, 48: -6, 53: -5, 55: -4, 60: -3, 63: -4, 67: -2,
          72: -2, 74: -5, 77: -6, 79: -3, 84: -4, 87: -9,
          91: -11, 92: -8, 96: 0, 99: -3, 104: -6}


def instrument(work: Path, *, velocity_tracking=50, sustain=False, resonance_db=-22) -> Path:
    source = ROOT / 'instruments/piano-in-162/sfz-custom'
    catalog = json.loads((source / 'manifest.json').read_text())
    bank = {Path(s['file']).stem: s for s in catalog['samples']}
    work.mkdir(exist_ok=True, parents=True)
    lines = ['// A1 studio piano. Sustain enabled.' if sustain else
             '// A1 studio piano. No sustain messages in this edition.',
             f'<global> amp_veltrack={velocity_tracking} loop_mode=no_loop']
    # Keep quiet bass attacks distinct even at the left hand's velocity 22.
    # Use half-integer boundaries for sfizz 1.2.3's gap filling.
    for lo, hi, layer in [(1, 17, 'piano'), (18, 49, 'mezzopiano'), (50, 127, 'mezzoforte')]:
        top = hi - .5 if hi < 127 else hi
        # The damper pedal should sustain sounding notes without muting new strikes.
        limit = 127 if sustain else 63
        lines.append(f'<group> lovel={lo-.5:g} hivel={top:g} locc64=0 hicc64={limit}')
        for key in range(21, 109):
            cents = np.interp(key, list(TUNING), list(TUNING.values()))
            release = np.interp(key, [36, 55, 72, 84], [.28, .36, .49, .66])
            # Draw the upper voice out of the octave. Ease the strong C4 sample.
            gain = np.interp(key, [32, 47, 55, 60, 67, 72, 79, 87, 99],
                             [.8, .6, .3, -1.8, .1, 1.9, 1.0, .4, .7])
            if hi == 17:
                gain -= 4
            if hi == 49 and key < 48:
                gain -= 2
            for family in ('close', 'pedal'):
                sample = bank[f'{family}-{layer}-{key:03}']
                path = source / sample['file']
                if sha256(path) != sample['sha256']:
                    raise ValueError(f'Sample checksum mismatch for {path}')
                start = sample['start']
                settings = f'ampeg_release={release:.3f} volume={gain:.2f}'
                if family == 'pedal':
                    start += round(.30 * sample['rate'])
                    settings = (f'ampeg_attack=.07 ampeg_release=.93 volume={gain+resonance_db:.2f} '
                                f'group={key+1000} note_polyphony=4 off_mode=normal off_time=.12')
                lines.append(f'<region> sample={path} key={key} offset={start} tune={cents:.2f} {settings}')
    sfz = work / 'A1-Studio.sfz'
    sfz.write_text('\n'.join(lines) + '\n')
    return sfz


def stereo_room(audio, width=.52, wet=.17):
    """Narrow the close pair, then add early reflections and a short diffuse tail."""
    mid = audio.mean(axis=1, keepdims=True)
    dry = mid + width * (audio - mid)
    rng = np.random.default_rng(162)
    # Overlap-add keeps memory bounded on the five-minute piece.
    size = 131072
    frames = 65536
    time = np.arange(frames)[:, None] / 48000
    ir = rng.normal(size=(frames, 2)) * np.exp(-6.91 * time / 1.48)
    ir *= np.clip((time - .012) / .026, 0, 1)
    freq = np.fft.rfftfreq(frames, 1 / 48000)[:, None]
    mask = (freq / (freq + 180)) ** 2 / (1 + (freq / 5400) ** 2)
    ir = np.fft.irfft(np.fft.rfft(ir, axis=0) * mask, axis=0)
    ir /= np.linalg.norm(ir, axis=0)
    for delay, gain in [(.017, .32), (.031, -.26), (.047, .23), (.067, .18)]:
        ir[round(delay * 48000), 0] += gain
        ir[round((delay + .004) * 48000), 1] += gain
    response = np.fft.rfft(ir, n=size, axis=0)
    result = dry.copy()
    for start in range(0, len(audio), frames):
        chunk = dry[start:start + frames]
        signal = .7 * chunk + .3 * chunk[:, ::-1]
        echo = np.fft.irfft(np.fft.rfft(signal, n=size, axis=0) * response, axis=0)
        n = min(size, len(audio) - start)
        result[start:start+n] += wet * echo[:n]
    return result


def encode(audio, path, title):
    """Save a lossless master and a separate 320 kbps listening copy."""
    import soundfile as sf
    import subprocess

    peak = np.max(np.abs(audio))
    if not np.isfinite(peak) or peak < 1e-6:
        raise ValueError('Invalid piano output')
    path.parent.mkdir(parents=True, exist_ok=True)
    sf.write(path, audio * (10**(-1.3/20) / peak), 48000, subtype='PCM_24')
    subprocess.run(['ffmpeg', '-nostdin', '-v', 'error', '-y', '-i', str(path),
                    '-c:a', 'libmp3lame', '-b:a', '320k', '-metadata', f'title={title}',
                    str(path.with_suffix('.mp3'))], check=True)
