# Production piano rendering

Current duller A1 output: `build/audio/bby_a1-piano162-mf-cap-resonance-v5.wav`
and `.mp3`. This caps every sample bank at mezzo-forte, including pedal-down
and the added resonance layer. Velocities 57–127 all select mezzo-forte;
quieter layers, source velocities and gain automation are retained. There are
no forte sample references in this profile. Resonance remains enabled with the
same settings; optional gentle-attack shaping is disabled. No EQ was added.
V5 lasts 296.399 seconds, rendered in 105.886 seconds at 48 kHz/24-bit stereo.
All 1,921 note-ons/offs match, all tracks finish with zero active voices, and the
raw tail ends in exact silence. Its [render manifest](renders/bby_a1-piano162-mf-cap-resonance-v5.json)
records the cap, resonance settings and source/instrument/audio hashes.
The composer accepted v5 after comparing raw recorded dynamics: the forte
recordings were judged too hard/noisy for this arrangement. This is the current
playback preference; it does not assert that the library's forte recordings are
digitally corrupt.

Earlier A1 output: `build/audio/bby_a1-piano162-resonance-v4.wav` and `.mp3`,
stereo 48 kHz/24-bit WAV, -1 dBFS sample peak. The earlier
`bby_a1-piano162-lmms` output remains available for comparison. Render manifests
and raw float audio are retained. No listening-based quality comparison is claimed.
V4 lasts 296.410 seconds and took 102.189 seconds to render. All 1,921 note-ons
and note-offs match; each track ends with zero active voices and exact silence.
The level-matched `build/auditions/at-224-v2-then-v4.mp3` contains 2:20–2:28
from v2, a one-second gap, then the same passage from v4. The reported rough
attack at 2:24 is not proven resolved by these numerical checks; v4 removes the
two-recording velocity blend as a possible source of roughness. Neither v2 nor
v4 clips the float master. The original samples remain unchanged.

The canonical composition is `BBY_A/bby_a1.mmpz`. The submodule is read-only.
Runtime binaries, sources for build headers, downloaded instruments and outputs
stay in the parent checkout's ignored `.tools/`, `instruments/` and `build/`.

## Engine

The production path uses **LMMS 1.2.2 itself**, with a native `bbysfizz`
instrument plugin embedding **sfizz 1.2.3**, with two local corrections described
below. There is no conversion to SF2 and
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
Ubuntu packages for LMMS data and development headers, and compiling LMMS from
the pinned official source tag. It requires the host C++ compiler, CMake,
pkg-config, Qt5 development files,
and the normal LMMS shared-library dependencies. It extracts packages locally
and does not install or reconfigure any global service.

The private plugin directory contains only the adapter, avoiding unused plugin
dependencies. A locally built LMMS executable, per-render config, and `LMMS_DATA_DIR`
keep execution within this project. Bootstrap instructions and exact version
pins are in the two scripts.

The sfizz bootstrap copies the pinned submodule into `.tools/sfizz-src` and fixes
an ADSR boundary condition: a note-off exactly at a delayed voice's start could
leave its delay counter at zero, preventing release forever. The fix accepts
zero as an expired delay. A native regression reproduces the fault at eight
nonzero event offsets with the old library and passes with the patched library.
The unpatched full prelude probe left 12 voices and constant DC after the ending;
the corrected probe leaves zero voices and exact silence. The sfizz submodule
stays clean. This is unrelated to adding a soft-pedal controller.

LMMS's offline mixer is bounded to four threads instead of automatically using
all 64 host cores. This changes only the render worker count. sfizz still uses
its 72-tap interpolation (quality 10), 512 voice capacity per track and the full
recordings. Background sample-loader priority warnings indicate an unsuccessful
request for real-time scheduling; playback does not require that privilege.

A sequential 32-second prelude comparison used the same prepared project,
patched sfizz, adapter and frozen crossfade SFZ. The source-built executable
completed in 14.96 s (23.60 CPU seconds, 33,186 voluntary context switches);
the Ubuntu executable took 35.79 s (134.84 CPU seconds, 969,299 voluntary
context switches). Each had 243 matching note events, zero final voices and
948 loader-priority warnings. This points toward mixer scheduling overhead,
but the compiler/build configurations also differ, so it does not isolate
worker count. Outputs are not bit-identical (maximum absolute difference
0.006847); see [compact measurements](renders/prelude-performance.json).

The full crossfade render took 195.98 s; selecting one recorded attack per note
reduced the subsequent full run to 102.19 s with the same engine binaries and
interpolation quality. Host load was not controlled, so these are observed run
times rather than a general speed guarantee. Loading the full sample bank into
RAM did not materially improve the standalone prelude probe (8.22 vs 8.61 s);
the normal streaming setup is retained.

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

The original mapping selected almost exclusively mezzo-piano recordings for the
prelude's normal velocities of 61–63, then applied squared velocity amplitude.
Together with the short release and dry pedal-up samples, this provides a
concrete explanation for the subdued attack and rapid damping. No soft-pedal
controller was added.

Generate the revised playback profile from the same unmodified samples:

```sh
uv run python -m bby_compose.piano_profile \
  instruments/piano-in-162/sfz-custom \
  --output instruments/piano-in-162/articulate-resonance
```

The five recorded dynamics use velocity bands 1–21, 22–38, 39–56, 57–87 and
88–127. Each note selects one recorded hammer attack. The experimental v2/v3
profile blended separate recorded dynamics, which could produce rough or phasey
attacks in chords; those files remain for comparison. Ordinary LMMS velocities
favor the brighter mezzo-forte recordings, while quiet accents retain the
pianissimo layer. `amp_veltrack=50`
uses linear velocity amplitude, and the damping release is 650 ms.

An optional `--gentle-attacks` variant starts the main mezzo-forte recordings at
70% amplitude and forte at 60%, rising to full amplitude over 50 ms. It leaves
the quieter layers and resonance envelope unchanged and applies no EQ. Generate
it into a separate directory, for example `instruments/piano-in-162/gentle-resonance`,
to keep the v4 profile available. The short
`build/diagnostics-220/220-original-then-gentle.mp3` compares the original and
gentler attacks at identical gain. This is a touch preference, not an additional
confirmed engine repair; the earlier full production render v4 remains available.

For notes played with CC64 below 64, an additional pedal-down recording supplies
a quiet resonance blend at -18 dB. It skips the first 300 ms, fades in over
80 ms, and releases over 1.2 seconds; repeated resonance voices are bounded to
four per pitch. This is recorded same-pitch resonance, not a physical cross-string
sympathetic or repedaling model. No sustain events are injected into the score.
Use `--dry` with a separate output directory to omit this layer. Generated SFZs
refer to the original WAVs by absolute path; regenerate after relocating samples.

Generate the current capped profile and render it:

```sh
uv run python -m bby_compose.piano_profile \
  instruments/piano-in-162/sfz-custom \
  --output instruments/piano-in-162/mf-cap-resonance --max-layer mezzoforte

uv run bby-production BBY_A/bby_a1.mmpz \
  --sfz instruments/piano-in-162/mf-cap-resonance/PianoIn162-Calibrated.sfz \
  -o build/audio/bby_a1-piano162-mf-cap-resonance-v5.wav
```

Keep the WAVs available at the paths recorded by the SFZ. `--prepare-only` writes and validates the derived MMP without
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
