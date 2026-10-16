# Production piano rendering

Completed A1 output: `build/audio/bby_a1-piano162-lmms.wav` and `.mp3`,
296.022 seconds, stereo 48 kHz/24-bit WAV, -1 dBFS sample peak. The native LMMS
log confirms 837 right-hand, 841 left-hand and 243 prelude note-ons and matching
note-offs, with no unsupported SFZ opcodes. The render manifest and raw float
audio are retained. No listening-based quality comparison is claimed.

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

The installed library is the **Purgatory Creek Korg edition of Piano in 162**,
distributed under its arrangement with Ivy Audio. The original Ivy SFZ torrent
did not yield samples during setup. This edition has 44.1 kHz/16-bit stereo
recordings, five dynamics and one recorded variant per note; it is not the
larger original SFZ edition with two round robins.

```sh
uv run python scripts/download_piano162.py
uv run python -m bby_compose.piano162 \
  instruments/piano-in-162/korg-original \
  --output instruments/piano-in-162/sfz-custom
```

The conversion recombines left/right KSF samples into stereo WAV with exact
PCM verification. It retains valid sample starts and interprets Korg's unset
`0xFFFFFF` start as zero. It supplies a custom SFZ mapping: five velocity bands
(1–25, 26–50, 51–75, 76–100, 101–127), 250 ms release, no loops, and CC64
switching between pedal-up/down recordings. These choices are not recovered
PCG settings or a claim to reproduce Ivy's original SFZ mapping. KMP gain/pan/
filter and PCG synthesis settings are not applied. No pedal events are added
to A1. The ambient sample family remains in the original download.

Render the installed instrument:

```sh
uv run bby-production BBY_A/bby_a1.mmpz \
  --sfz instruments/piano-in-162/sfz-custom/PianoIn162-Close-Custom.sfz \
  -o build/audio/bby_a1-piano162-lmms.wav
```

Preserve the SFZ's sample-relative directory tree. `--prepare-only` writes and validates the derived MMP without
launching LMMS. Each full run records an MMP, LMMS log, per-run config, original
32-bit float WAV and render manifest under `build/production/<output-stem>/`.

LMMS renders stereo 48 kHz float at its best sinc interpolation setting. The
adapter uses 512 voices per track and sfizz's highest sample interpolation
quality in freewheeling mode. A 24-bit master receives only constant gain to a
-1 dBFS sample peak; no dynamics compression, limiter or additional reverb.
The original float render is retained, and excess trailing silence is trimmed
after the last sample within 80 dB of the peak plus half a second. This avoids
retaining tens of seconds of sample-library noise after the release. Manifests record source,
SFZ and audio hashes, exact command, peak/gain and duration.

## Verification status

The native plugin passed an SFZ test-instrument smoke render and a complete A1
render through LMMS. The Piano in 162 conversion verified all 880 stereo PCM
files against their KSF channels. Both pedal states and all five velocity bands
passed a sounding-note probe. Unit tests check native note/automation
preservation, Korg sentinel offsets/PCM decoding, constant-gain mastering and
absence of changes to the BBY_A source and submodule state. Native plugin logs
record note-on/off totals and unsupported SFZ opcodes for each full render.

The source samples remain copyright Ivy Audio and are excluded from Git.
Purgatory Creek prohibits repackaging/modifying for redistribution; the local
conversion is for this project's private playback. Preserve its source and
license notes with the ignored download and generated instrument manifest.
The historical TimGM preview remains a separate FluidSynth workflow.

The small tracked [provenance manifest](piano162-provenance.json) records the
authorized download URL, archive checksum, rights and original SFZ availability.
