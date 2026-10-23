# Audio transcription environment

This directory contains an isolated Python 3.11 environment for Demucs source
separation and Spotify Basic Pitch transcription. The package lock includes
Basic Pitch's declared TensorFlow dependency, but the ONNX backend does not
need TensorFlow; omit it during installation to avoid its large wheel:

```sh
UV_CACHE_DIR="$PWD/.uv-cache" uv sync --locked --python 3.11 \
  --project tools/audio-transcription --no-install-package tensorflow
```

Run project scripts with
`tools/audio-transcription/.venv/bin/python`. The CPU PyTorch and torchaudio
wheels are selected from the PyTorch CPU index. NumPy is constrained below 2
for compatibility with Basic Pitch and the selected PyTorch wheels.

The Basic Pitch ONNX model is installed with the package at
`.venv/lib/python3.11/site-packages/basic_pitch/saved_models/icassp_2022/nmp.onnx`.
Its SHA-256 is
`2c3c1d144bfa61ad236e92e169c13535c880469a12a047d4e73451f2c059a0ec`.
