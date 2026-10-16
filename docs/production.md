# Production piano rendering

The canonical composition is `BBY_A/bby_a1.mmpz`. The submodule is read-only.
Runtime binaries, sources for build headers, downloaded instruments and outputs
stay in the parent checkout's ignored `.tools/`, `instruments/` and `build/`.

## Engine

The production path uses **LMMS 1.2.2 itself**, with a native `bbysfizz`
instrument plugin embedding **sfizz 1.2.3**. There is no conversion to SF2 and
no standalone FluidSynth stage. LMMS retains the original piano note lengths,
overlap behavior, tempo automation, and connected gain automation.

`prepare()` writes a disposable uncompressed MMP with the same musical data,
replaces the unavailable Windows NeoPiano instrument with the SFZ adapter, and
removes muted/empty instrument tracks. The active `Right`, `Left` and `Trial`
tracks contain 1,921 notes. The disconnected `RightVol` automation stays
disconnected. The right hand retains its stored 68.0068% track gain.

## Build

```sh
git submodule update --init --recursive vendor/sfizz
uv sync --locked
uv run python scripts/bootstrap_sfizz.py
uv run python scripts/bootstrap_lmms.py
```

The current native bootstrap targets Ubuntu 24.04 x86_64, using checksum-pinned
Ubuntu LMMS 1.2.2 packages and build headers from the matching official source
tag. It requires the host C++ compiler, CMake, pkg-config, Qt5 development files,
and the normal LMMS shared-library dependencies. It extracts packages locally
and does not install or reconfigure any global service.

The private plugin directory contains only the adapter, avoiding unused plugin
dependencies. A copied LMMS executable, per-render config, and `LMMS_DATA_DIR`
keep execution within this project. Bootstrap instructions and exact version
pins are in the two scripts.

## Render

After Piano in 162 SFZ samples have been acquired and extracted:

```sh
uv run bby-production BBY_A/bby_a1.mmpz \
  --sfz 'instruments/piano-in-162/IvyAudio-PianoIn162-Close.sfz' \
  -o build/audio/bby_a1-piano162-lmms.wav
```

Use the actual SFZ path printed by acquisition; preserve its sample-relative
directory tree. `--prepare-only` writes and validates the derived MMP without
launching LMMS. Each full run records an MMP, LMMS log, per-run config, original
32-bit float WAV and render manifest under `build/production/<output-stem>/`.

LMMS renders stereo 48 kHz float at its best sinc interpolation setting. The
adapter uses 512 voices per track and sfizz's highest sample interpolation
quality in freewheeling mode. A 24-bit master receives only constant gain to a
-1 dBFS sample peak; no dynamics compression, limiter or additional reverb.
The original float render is retained, and excess trailing silence is trimmed
after the last sample above -100 dBFS plus half a second. Manifests record source,
SFZ and audio hashes, exact command, peak/gain and duration.

## Verification status

The native plugin passed an SFZ test-instrument smoke render and a complete A1
render using that synthetic test instrument. These establish the engine path;
they are not Piano in 162 renders. Unit tests check native note/automation
preservation and absence of changes to the BBY_A source and submodule state.
The historical TimGM preview remains a separate FluidSynth workflow.
