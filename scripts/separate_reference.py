"""Local Demucs separation with unscaled float audio and an integrity report."""
from pathlib import Path
import argparse
import hashlib
import importlib.metadata
import json
import os
import random
import time

import numpy as np
import soundfile as sf
import torch
from demucs.api import Separator


def main():
    p = argparse.ArgumentParser(__doc__)
    p.add_argument('audio', type=Path)
    p.add_argument('--output', type=Path, required=True)
    p.add_argument('--model', default='htdemucs_ft')
    p.add_argument('--device', default='cpu')
    p.add_argument('--threads', type=int, default=4)
    args = p.parse_args()
    if (args.output/'separation.json').exists():
        raise SystemExit('Separation already exists; choose a new output directory')
    args.output.mkdir(parents=True, exist_ok=True)
    root = Path(__file__).resolve().parents[1]
    os.environ.setdefault('TORCH_HOME', str(root/'.tools/torch'))
    torch.set_num_threads(args.threads)
    random.seed(0)
    torch.manual_seed(0)
    data, rate = sf.read(args.audio, dtype='float32', always_2d=True)
    start = time.monotonic()
    separator = Separator(model=args.model, device=args.device, shifts=1,
                          overlap=0.25, progress=True, jobs=0)
    with torch.inference_mode():
        original, results = separator.separate_tensor(torch.from_numpy(data.T), sr=rate)
    original = original.cpu().numpy().T
    arrays = {name: value.cpu().numpy().T for name, value in results.items()}
    total = sum(arrays.values())
    # Do not force mixture consistency: preserve the actual model predictions.
    residual = original-total
    for name, value in arrays.items():
        sf.write(args.output/f'{name}.wav', value, separator.samplerate, subtype='FLOAT')
    sf.write(args.output/'instrumental.wav', sum(value for name, value in arrays.items() if name != 'vocals'),
             separator.samplerate, subtype='FLOAT')
    signal_rms = float(np.sqrt(np.mean(original.astype(float)**2)))
    residual_rms = float(np.sqrt(np.mean(residual.astype(float)**2)))
    report = dict(model=args.model, demucs_version=importlib.metadata.version('demucs'),
                  torch_version=torch.__version__, device=args.device, threads=args.threads,
                  seed=0, shifts=1, overlap=0.25, sample_rate=separator.samplerate,
                  duration_seconds=len(original)/separator.samplerate,
                  elapsed_seconds=time.monotonic()-start,
                  source_sha256=hashlib.sha256(args.audio.read_bytes()).hexdigest(),
                  source=str(args.audio), subtype='FLOAT', normalization='none; model output levels preserved',
                  mixture_reconstruction_residual_rms=residual_rms,
                  mixture_reconstruction_residual_relative_db=20*np.log10(max(residual_rms,1e-15)/signal_rms),
                  stems={name:dict(peak=float(np.max(np.abs(value))),
                                   rms=float(np.sqrt(np.mean(value.astype(float)**2))),
                                   sha256=hashlib.sha256((args.output/f'{name}.wav').read_bytes()).hexdigest())
                         for name, value in arrays.items()},
                  notes=['Estimated stems, not original recording session tracks.',
                         'Reconstruction residual does not measure separation or transcription accuracy.'])
    (args.output/'separation.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
