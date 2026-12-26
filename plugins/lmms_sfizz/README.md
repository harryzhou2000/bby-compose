# Native LMMS SFZ adapter

`BbySfizz.cpp` is a small GPL-2.0-or-later native instrument plugin for LMMS
1.2.2's private C++ ABI. It embeds the pinned BSD-2-Clause sfizz library.
LMMS handles the song timeline, note scheduling, native track gain automation,
mixing and WAV export. The adapter forwards note/CC/pitch events, renders sfizz
stereo blocks, and passes them through `InstrumentTrack::processAudioBuffer`.

This is a headless rendering instrument. It intentionally has no interactive
instrument editor beyond LMMS's default view. It fails the process if an SFZ
cannot load, and logs the loaded region/sample counts and unsupported opcodes.
This avoids silently exporting a substituted or missing instrument.

Build with `uv run python scripts/bootstrap_lmms.py` after initializing the
`vendor/sfizz` submodule. The adapter has 512 voices per track, 32,768-frame
sample preloads, sample interpolation quality 10, and freewheeling enabled so
offline rendering waits for streamed samples. No additional oversampling is
used. Any SFZ round-robin randomization remains the library's own behavior.

The source follows LMMS's published `Instrument`, `InstrumentPlayHandle` and
VeSTige plugin interfaces. LMMS and sfizz licenses are available in their source
trees. Piano in 162 samples have separate terms and are not part of this plugin.

## Native automation and matched renders

The adapter exposes three optional LMMS integer models on each instrument.
They are named `cc64` (sustain), `cc66` (sostenuto) and `cc1` (modulation).
The [project writer](../../src/bby_compose/lmms_performance.py) gives each model
a unique object ID and attaches a normal discrete automation pattern. Edit the
curves in LMMS's automation editor. The plugin has no separate knob panel.
A missing lane leaves the SFZ default alone. The internal initial value −1
keeps that default until the first point, including when that point is zero.
For simultaneous attacks the adapter sends controllers and declared
keyswitches first. The saved `keyswitches` attribute lists their MIDI keys.

Rebuild the local LMMS executable and adapter with the bootstrap above.
For an existing verified toolchain use `--skip-download`. The comparison
uses the saved piano MIDI and A1 Studio SFZ from
[Signal and Answer](../../compose/bby_a1_signal/) and the output directory
from a [Breakwater render](../../compose/breakwater/README.md). Select a new
output directory on each run.

```sh
uv run --locked python scripts/compare_lmms.py \
  --piano build/bby_a1_signal --orchestra build/orchestra/take2 \
  --controls -o build/matched-hosts
```

The script writes `project.mmp`, a copy of the input performance or excerpt,
`python.wav`, `lmms.wav` and `comparison.json` in each passage's folder. The
MMP uses absolute local SFZ paths. The piano shares one instance between
hands. Each orchestral part has its own instance and patch, including parts
sharing a MIDI channel. The orchestral input already contains wheel curves
and keyswitches. The mapping supplies the patch, balance and switch identities.
Use the native project directly for the orchestra. The older
`bby-production --sfz` workflow assigns one piano to every active track.

The comparison uses the following settings.

- Both hosts start from the same 4/4, integer-BPM grid at 48 ticks per
  quarter. Absolute times are rounded once, with a one-tick minimum note
  length. Conflicting controller changes at one tick are rejected. The
  exporter supports keys 0–107 and 10–234 BPM so that each mixer period
  contains at most one tick boundary at 48 kHz.
- The direct renderer uses a 256-frame period to match offline LMMS for this
  check. The usual direct default is 512. The adapter computes the tick's
  offset inside the period from the LMMS playhead. `BBY_SFIZZ_TRACE=1`
  records controller and note dispatches for verification.
- `BBY_LMMS_SERIAL=1` runs mixer jobs on the render thread. This makes
  the order of sfizz's shared random draws repeatable. Python visits the
  same parts in the same order in a fresh process. Normal LMMS exports
  still use the default worker pool.
- The writer converts the direct stereo balance into LMMS gain and pan.
  The dry stereo buses receive the same room response and one common gain
  per pair before 24-bit export. The MMP itself exports the dry mix.
- Python schedules the listening render independently. A separate
  `replay/dry.wav` replays LMMS's actual note and controller timestamps
  to isolate timing and order from sampling and mixing. The report measures
  sample offsets, relative residual power and waveform correlation.
- `--controls` adds LMMS exports with either pedal, both pedals or the
  wheel automation removed. The script checks every remaining event
  against the original LMMS export. Those files retain the same gain.
