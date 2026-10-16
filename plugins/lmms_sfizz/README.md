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
