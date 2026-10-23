"""Compare vocal note candidates against an independent monophonic pYIN track.

Disagreement is a review flag, not proof that a polyphonic vocal note is wrong.
"""
from pathlib import Path
import argparse
import csv
import json

import librosa
import numpy as np


def main():
    p = argparse.ArgumentParser(__doc__)
    p.add_argument('workspace', type=Path)
    args = p.parse_args()
    folder = args.workspace
    cache = folder/'analysis/vocal-pyin.npz'
    sr, hop = 22050, 256
    if cache.exists():
        data = np.load(cache)
        f0, voiced_prob = data['f0'], data['voiced_prob']
    else:
        audio, _ = librosa.load(folder/'media/stems/vocals.wav', sr=sr)
        f0, _, voiced_prob = librosa.pyin(audio, fmin=librosa.note_to_hz('C2'),
                                        fmax=librosa.note_to_hz('C6'), sr=sr,
                                        frame_length=2048, hop_length=hop)
        np.savez_compressed(cache, f0=f0, voiced_prob=voiced_prob)
    times = librosa.frames_to_time(np.arange(len(f0)), sr=sr, hop_length=hop)
    midi = librosa.hz_to_midi(f0)
    raw = json.loads((folder/'raw-notes.json').read_text())
    rows = []
    for index, note in enumerate(raw['vocals']):
        # Exclude boundaries, which are sensitive to different window centering.
        selected = ((times >= note['start']+0.02) & (times < note['end']-0.02)
                    & np.isfinite(midi) & (voiced_prob >= 0.5))
        cents = (midi[selected]-note['pitch'])*100
        agreement = float(np.mean(np.abs(cents) <= 50)) if len(cents) else None
        rows.append(dict(event=index, start=note['start'], end=note['end'],
                         pitch=note['pitch'], activation=note['activation'],
                         pyin_voiced_frames=int(len(cents)),
                         median_cents_difference=float(np.median(cents)) if len(cents) else None,
                         within_50_cents_fraction=agreement,
                         review='no independent voiced evidence' if agreement is None else
                         'pitch tracker disagreement' if agreement < 0.5 else 'pitch tracker agreement'))
    report = dict(method='librosa pYIN monophonic fundamental tracking, compared with Basic Pitch vocal notes',
                  sample_rate=sr, hop_length=hop, voiced_probability_threshold=0.5,
                  notes=len(rows), agreement_notes=sum(r['review']=='pitch tracker agreement' for r in rows),
                  disagreement_notes=sum(r['review']=='pitch tracker disagreement' for r in rows),
                  no_independent_evidence_notes=sum(r['within_50_cents_fraction'] is None for r in rows),
                  limitations=['pYIN follows one predominant pitch, whereas the stem can contain backing vocals.',
                               'Both trackers can make octave errors or agree on a separation artifact.',
                               'This comparison is not an accuracy measurement against ground truth.',
                               'No listening verification was performed.'], events=rows)
    (folder/'pitch-review.json').write_text(json.dumps(report, indent=2)+'\n')
    with (folder/'pitch-review.csv').open('w') as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    print(json.dumps({k:v for k,v in report.items() if k != 'events'}, indent=2))


if __name__ == '__main__':
    main()
