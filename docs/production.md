# Production piano rendering

## Rebuild the three current editions

Run these commands from the repository root. Use a fresh clone for a comparison
run. The renderers write to fixed names under `build/audio/` and can overwrite
existing masters.

**First setup** on Ubuntu 24.04 x86_64 requires Git, uv, the [native build
dependencies](#build) and FFmpeg with libmp3lame for MP3 encoding. The download
script verifies the separate 1.6 GB Piano in 162 Korg archive. If you have a
verified copy already, place it at
`instruments/downloads/PurgatoryCreek-PianoIn162-source.zip` before running the
script. The setup generates the stereo samples and A1's capped profile locally.

```sh
git submodule update --init --recursive BBY_A vendor/sfizz
uv sync --locked
uv run --locked python scripts/bootstrap_tools.py
uv run --locked python scripts/bootstrap_sfizz.py
uv run --locked python scripts/bootstrap_lmms.py
uv run --locked python scripts/download_piano162.py
uv run --locked python -m bby_compose.piano162 \
  instruments/piano-in-162/korg-original --output instruments/piano-in-162/sfz-custom
uv run --locked python -m bby_compose.piano_profile \
  instruments/piano-in-162/sfz-custom --output instruments/piano-in-162/mf-cap-resonance \
  --max-layer mezzoforte
```

**Render** any of the three after setup. A1 v5 reads the original LMMS project
directly. Its editable LilyPond import serves the preview workflow. X v8 and
X1 v5 compile their own LilyPond scores, restore velocities from the matching
`.performance.json` files, build their sample blends and create temporary LMMS
projects. All three use the native BBY sfizz adapter and Piano in 162.

```sh
# A1 v5
a1=build/audio/bby_a1-piano162-mf-cap-resonance-v5
uv run --locked bby-production BBY_A/bby_a1.mmpz \
  --sfz instruments/piano-in-162/mf-cap-resonance/PianoIn162-Calibrated.sfz \
  -o "$a1.wav"
ffmpeg -nostdin -i "$a1.wav" -c:a libmp3lame -b:a 320k "$a1.mp3"

# X continuous v8 and X1 hybrid v5 each produce both WAV and MP3
uv run --locked python compose/bby_a1_x/render.py
uv run --locked python compose/bby_a1_x1/render.py
```

**Verify** the seven musical source files independently of any saved audio.

```sh
grep -v '  build/' releases/latest.sha256 | sha256sum -c -
uv run --locked python -m unittest discover -s tests -v
```

Use the `.render.json` reports next to the WAVs to check note-on and note-off
totals (1,921 / 1,794 / 2,860), zero remaining voices and duration against the
[version guide](../VERSIONS.md). X and X1 also check notes, velocities, tempo
and sample selection. Native renders can differ at the sample level. The full
`sha256sum -c releases/latest.sha256` verifies the exact saved masters and
sources.

In the 2026-12-12 rebuild, all three WAVs matched the original frame counts.
The X and X1 MIDI files matched their archived SHA-256 hashes. Subtracting
each saved WAV from its rebuilt counterpart gave peak differences of
−87.6 dBFS for X and −132.5 dBFS for X1. A1 varied more. A repeat using
the original LMMS, adapter, sfizz, project and SFZ files (all verified by
hash) had a peak difference of −12.8 dBFS near 1:35.5. Keep the local A1 masters for exact
playback. The [X and X1 release](../VERSIONS.md#published-x-and-x1-snapshot)
also preserves the original files.

## Original A1 piano sound

The accepted A1 render is `build/audio/bby_a1-piano162-mf-cap-resonance-v5.wav`
and `.mp3`. This caps every sample bank at mezzo-forte, including pedal-down
and the added resonance layer. Velocities 57–127 all select mezzo-forte;
quieter layers, source velocities and gain automation are retained. There are
no forte sample references in this profile. Resonance remains enabled with the
same settings; optional gentle-attack shaping is disabled. No EQ was added.
V5 lasts 296.399 seconds, rendered in 105.886 seconds at 48 kHz/24-bit stereo.
All 1,921 note-ons/offs match, all tracks finish with zero active voices, and the
raw tail ends in exact silence. Its [render manifest](../bkp/records/bby_a1/bby_a1-piano162-mf-cap-resonance-v5.json)
records the cap, resonance settings and source/instrument/audio hashes.
The composer accepted v5 after comparing raw recorded dynamics: the forte
recordings were judged too hard/noisy for this arrangement. This is the current
playback preference; it does not assert that the library's forte recordings are
digitally corrupt.

Earlier experiments used different sample blends and attack settings.
The [v4 report](../bkp/records/bby_a1/bby_a1-piano162-resonance-v4.json)
records the single-attack trial. The [first LMMS report](../bkp/records/bby_a1/bby_a1-piano162-lmms.json)
records the initial production run. Only the accepted v5 master remains in
the active render folder.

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

The current native bootstrap targets Ubuntu 24.04 x86_64, using checksum-pinned
Ubuntu packages for LMMS data and development headers, and compiling LMMS from
the pinned official source tag. The original `libsndfile1-dev` headers come
from Ubuntu's snapshot archive because newer revisions replaced that version
in the package index. The build requires the host C++ compiler, CMake,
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
0.006847); see [compact measurements](../bkp/records/bby_a1/prelude-performance.json).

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
to keep the v4 profile available. The historical gentle-attack comparison
used identical gain for both variants.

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
32-bit float WAV under `build/production/<output-stem>/`. The generated render
manifest goes beside the output WAV.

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
