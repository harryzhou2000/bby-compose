"""Render A1 with the original LMMS timing and the studio piano profile."""
from collections import Counter
import json
from pathlib import Path
import subprocess
import sys

import mido
import numpy as np
import soundfile as sf

from bby_compose.a1_piano import encode, instrument, stereo_room
from bby_compose.cli import apply_velocities, compile_midi, events, expected_events
from bby_compose.lmms import extract, lily_source
from bby_compose.production import ROOT, sha256
from bby_compose.timing import tempo_changes

HERE = Path(__file__).parent.resolve()
WORK = ROOT / 'build/bby_a1-studio-v6'
PROJECT = ROOT / 'BBY_A/bby_a1.mmpz'
REFERENCE = ROOT / 'BBY_A/bby_main.mp3'
DRY = WORK / 'a1-studio-native.wav'
OUTPUT = ROOT / 'build/audio/bby_a1-studio-v6.wav'


def verify():
    data = json.loads((HERE / 'bby_a1.performance.json').read_text())
    original = extract(PROJECT)
    lily_source(original)  # Assign the imported voice channels.
    for key in ('tracks', 'tempo', 'source_sha256', 'master_volume', 'time_signature'):
        if original[key] != data[key]:
            raise ValueError(f'Original project and performance data disagree on {key}')
    midi = WORK / 'a1.midi'
    compile_midi(HERE / 'bby_a1.ly', midi)
    score = mido.MidiFile(midi)
    apply_velocities(score, data)
    if Counter(events(score)) != Counter(expected_events(data)):
        raise ValueError('This comparison requires the original A1 notes and velocities')
    changes = []
    tick = 0
    for msg in mido.merge_tracks(score.tracks):
        tick += msg.time
        if msg.type == 'set_tempo':
            changes.append((tick * 48 / score.ticks_per_beat, msg.tempo))
    if changes != [(t, int(60000000 / bpm)) for t, bpm in tempo_changes(data)]:
        raise ValueError('LilyPond and LMMS tempo maps differ')
    score.save(midi)
    print(f'Matched {len(events(score))} notes and {len(changes)} tempo events', flush=True)


def native():
    verify()
    piano = instrument(WORK / 'instrument')
    subprocess.run([sys.executable, '-m', 'bby_compose.production', str(PROJECT),
                    '--sfz', str(piano), '-o', str(DRY)], cwd=ROOT, check=True)
    report = json.loads(DRY.with_suffix('.render.json').read_text())
    if report['unsupported_opcodes'] or any(t['active_voices'] for t in report['native_events']):
        raise RuntimeError('Check native instrument and voice diagnostics before mastering')


def smooth(values, sigma, axis):
    """Gaussian smoothing with edge extension on the frame or band axis."""
    radius = int(np.ceil(3 * sigma))
    kernel = np.exp(-.5 * (np.arange(-radius, radius + 1) / sigma) ** 2)
    kernel /= kernel.sum()
    pad = [(0, 0)] * values.ndim
    pad[axis] = (radius, radius)
    padded = np.pad(values, pad, mode='edge').swapaxes(0, axis)
    return sum(float(k) * padded[i:i+values.shape[axis]]
               for i, k in enumerate(kernel)).swapaxes(0, axis)


def match_tone(played, reference):
    """Estimate smooth EQ and dynamics from the same music on the old piano.

    Only power in overlapping frequency bands is measured on the guide.
    All sounding bins, their phases and the note releases come from the new take.
    """
    size, hop = 4096, 512
    win = np.hanning(size).astype('f')[:, None]
    bands = np.geomspace(220, 20220, 151) - 220
    bins = np.fft.rfftfreq(size, 1/48000)
    position = np.interp(bins, bands, np.arange(len(bands)))
    lower = np.floor(position).astype(int)
    frac = (position - lower).astype('f')

    def analyze(samples):
        # Mid and side carry different information on the two pianos.
        center = samples.mean(axis=1)
        pair = np.column_stack((center, samples[:, 0] - center))
        return np.pad(pair, ((size, size), (0, 0)))

    def power(spectrum):
        values = np.abs(spectrum)**2
        total = np.empty((len(values), len(bands)+1, 2), dtype='f')
        for i, frame in enumerate(values):
            for ch in range(2):
                lo = np.bincount(lower, frame[:, ch] * (1-frac), len(bands)+1)
                hi = np.bincount(lower+1, frame[:, ch] * frac, len(bands)+1)
                total[i, :, ch] = lo + hi
        total = smooth(smooth(total, 1.03, 1), 1.55, 0)
        # Share information between channels and limit corrections in gaps.
        floor = .000002 * total.sum((1, 2), keepdims=True) + 1e-6
        return .77 * total + .23 * total.mean(-1, keepdims=True) + floor

    a, b = analyze(played), analyze(reference)
    result = np.zeros_like(a)
    count = (len(a)-size)//hop + 1
    for start in range(0, count, 192):
        frames = np.arange(max(0, start-10), min(count, start+202))
        indices = frames[:, None]*hop + np.arange(size)
        source = np.fft.rfft(a[indices] * win, axis=1)
        target = power(np.fft.rfft(b[indices] * win, axis=1))
        diff = 10*np.log10(target / power(source))
        gain = np.clip(.91*smooth(diff, .65, 1), -16, 14)
        db = gain[:, lower]*(1-frac[:, None]) + gain[:, lower+1]*frac[:, None]
        wet = np.fft.irfft(source * 10**(db/20), axis=1) * win * (8*hop/(3*size))
        for i, frame in enumerate(frames):
            if start <= frame < start+192:
                result[frame*hop:frame*hop+size] += wet[i]
    center, side = result[size:size+len(played)].T
    return np.column_stack((center+side, center-side))


def master():
    played, rate = sf.read(DRY, dtype='float32')
    if rate != 48000 or played.shape[1] != 2 or abs(len(played)/rate-296) > 2:
        raise ValueError('Expected the full A1 stereo performance')
    # The MP3 lags the score by about 53 ms, including encoder delay.
    # Move only the measuring window, leaving the score clock intact.
    raw = subprocess.check_output(['ffmpeg', '-nostdin', '-v', 'error', '-i', str(REFERENCE),
                                   '-ar', '48000', '-ac', '2', '-f', 'f32le', '-'])
    guide = np.frombuffer(raw, dtype='<f4').reshape(-1, 2)
    played = np.pad(played, ((0, rate), (0, 0)))
    guide = guide[2544:2544+len(played)]
    if len(guide) != len(played):
        raise ValueError('The guide must cover the complete performance')
    dry = stereo_room(played, width=.49, wet=.208)
    dry *= np.sqrt(np.mean(guide**2) / np.mean(dry**2))
    audio = match_tone(dry, guide)
    encode(audio, OUTPUT, 'BBY A1 · Studio v6')
    print(f'Wrote {OUTPUT} and MP3, {len(audio)/rate:.3f} s, SHA256 {sha256(OUTPUT)}')


if __name__ == '__main__':
    native()
    master()
