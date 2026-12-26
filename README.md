# BBY composition

Compose in LilyPond and render scores and audio locally.

## Orchestra

[Signal and Answer for orchestra](compose/bby_a1_signal_orchestra/) carries
the 241-bar piano edition through four statements in one continuous movement.
[Conductor’s score](build/bby_a1_signal_orchestra/score.pdf) ·
[Listen](build/bby_a1_signal_orchestra/audio/mix.mp3) ·
[Follow the score and players](build/bby_a1_signal_orchestra/signal-and-answer.mp4)

[Breakwater](compose/breakwater/) is an eight-bar example for 20 independent
parts. The [direct Python renderer](src/bby_compose/orchestra.py) routes each
named MIDI track to its own sfizz instance using Virtual Playing Orchestra.
See the [score and render instructions](compose/breakwater/README.md) for
articulation changes, modulation curves and individual stereo exports.

## Current piano scores and renders

| Composition | Edition | Editable score | Audio |
| --- | --- | --- | --- |
| A1 · original piano adaptation | Piano in 162, mf cap and resonance v5 | [A1](compose/bby_a1/bby_a1.ly) | [MP3](build/audio/bby_a1-piano162-mf-cap-resonance-v5.mp3) · [WAV](build/audio/bby_a1-piano162-mf-cap-resonance-v5.wav) |
| A1 X · lyrical variation | continuous-v8 | [X](compose/bby_a1_x/bby_a1_x.ly) | [MP3](build/audio/bby_a1_x-continuous-v8.mp3) · [WAV](build/audio/bby_a1_x-continuous-v8.wav) |
| A1 X1 · piano march | hybrid-v5 | [X1](compose/bby_a1_x1/bby_a1_x1.ly) | [MP3](build/audio/bby_a1_x1-hybrid-v5.mp3) · [WAV](build/audio/bby_a1_x1-hybrid-v5.wav) |

Keep each score with its matching `.performance.json`. The [version guide](VERSIONS.md)
lists the published X and X1 assets and the local checksums for all three.
The [archive](bkp/README.md) holds earlier editions and the detailed render reports.

### New listening editions

- [A1 Studio v6](compose/bby_a1/README.md#studio-v6) keeps the original music
  and uses the BBY_A MP3 as a guide to piano tone and dynamics.
- [Signal and Answer](compose/bby_a1_signal/) gives the song four complete
  statements in 241 bars. The first follows the TV transcription’s timing.
  In [III](build/bby_a1_signal/onde.mp3) the hands answer each other an
  octave apart. The 48-bar [development](build/bby_a1_signal/development.mp3)
  weaves fragments of the tune into bass, triplets and chords.
  [IV](build/bby_a1_signal/come-in-a1.mp3) keeps the fifty-bar form of A1’s
  third statement. Listen for the five Cs in the left hand under the repeated
  G, then [follow the tune](build/video/ritorno.mp4) into the right
  thumb and up to the title call.
  [Score](compose/bby_a1_signal/bby_a1_signal.ly) ·
  [PDF](build/bby_a1_signal/signal.pdf) · [MP3](build/audio/bby_a1-signal-and-answer.mp3) ·
  [Follow the score on video](build/video/bby_a1_signal.mp4) ·
  [Build and check the video](compose/bby_a1_signal/README.md#score-video).
- [Compare the recordings locally](notes/bby-a1-listen.html) or read the
  [pitch, rhythm and performance comparison](notes/bby-a1-piano-and-voice.md).

The listening page embeds six MP3s and the *Signal and Answer* PDF. It
includes the TV and BBY_A originals, Studio v6, X, X1 and Signal. The builder
uses 160 kbps copies of the four piano WAV masters when available. The original
MP3s and the archived takes stay on disk.
[Passage 07](notes/bby-a1-listen.html#signal-7) plays the full second statement.
[Passage 15](notes/bby-a1-listen.html#signal-15) follows the development.
[Passage 18](notes/bby-a1-listen.html#signal-18) traces the tune between the hands.
[Passage 20](notes/bby-a1-listen.html#signal-20) aligns IV and the BBY_A MP3.
Git ignores the assembled page and the rendered media. After changing a render or
the [player template](notes/bby-a1-listen.template.html), run
`python3 scripts/build_a1_listen.py` to refresh the local copy.

### Production workflow

To [render all three piano tracks](docs/production.md#rebuild-the-three-current-editions),
use the native LMMS workflow. Git tracks the music and render code. The setup
downloads Piano in 162 separately. Preserve the original WAVs and MP3s for
exact playback, especially A1, whose audio is backed up locally.

The accepted A1 render was made with native LMMS and a pinned sfizz adapter.
It uses the Ivy-authorized Purgatory Creek Korg sample
edition, privately converted to a custom SFZ mapping, with calibrated velocity
bands capped at mezzo-forte, longer damping release and a quiet sampled
pedal-resonance layer. Forte recordings are excluded from that original A1 profile. See
[production setup](docs/production.md) for the build, provenance, edition limits
and render commands. The FluidSynth workflow below remains the TimGM preview path.

The canonical source for **BBY_A is `BBY_A/bby_a1.mmpz`**, as selected by the
composer. `BBY_A` is a source submodule, kept unchanged. `bby_main.mmpz` and its
derived [score and performance data](bkp/bby_main/) are historical versions.

`compose/bby_a1/bby_a1.ly` is the editable piano-only LilyPond working score derived from
the canonical project. Its sibling `bby_a1.performance.json` records source hash,
note velocities, MIDI voice assignments, and LMMS volume automation. Future
composition edits go into `.ly`; reimporting requires a different destination
so it cannot silently replace those edits.

## Setup

```sh
uv sync --locked
uv run python scripts/bootstrap_tools.py
```

The bootstrap downloads checksum-pinned LilyPond 2.26.0 and extracts the Ubuntu
24.04 FluidSynth 2.3.4 executable into ignored `.tools/`. It does not install
system packages. This machine already has `libfluidsynth.so.3`, its dependencies,
and `/usr/share/sounds/sf2/TimGM6mb.sf2`. A fresh machine needs those native
dependencies and a separately obtained SF2/SF3 instrument. `uv` manages Python
dependencies, not native synthesizer libraries. On another platform, install
native LilyPond and FluidSynth and set `LILYPOND` and `FLUIDSYNTH` to their paths.
`MUSICXML2LY` can override that converter too.

For local cache confinement, append `--cache-dir .uv-cache` to `uv` commands.
This Codex sandbox requires escalation when running FluidSynth: its linked
PulseAudio libraries hang during initialization under the sandbox, including
for `--help`. The actual render uses `-ni -F` and creates no playback driver.

## FluidSynth preview

```sh
uv run bby render compose/bby_a1/bby_a1.ly -o build/audio/bby_a1.wav

# Substitute a higher-quality SF2/SF3; keep large libraries outside Git.
uv run bby render compose/bby_a1/bby_a1.ly \
  --soundfont instruments/piano.sf2 -o build/audio/bby_a1-piano.wav
```

The pipeline is `.ly -> LilyPond MIDI -> source velocity restoration -> FluidSynth
floating-point stems -> per-hand LMMS gain envelopes -> 24-bit stereo WAV`.
LilyPond runs without page output. The render report records hashes, note counts,
added/missing source events, audio duration, peak, and any gain applied to prevent
clipping. Intermediate MIDI, stems and logs are under `build/`.

Unchanged notes retain original velocities, matched by channel, onset, and pitch.
New/moved notes use LilyPond's velocity. Imported volume curves remain tied to
absolute score time; edit the sidecar when moving sections or changing expression.
Tempo changes require updating or omitting that sidecar. Imported step and
linear tempo automation is encoded in LilyPond and MIDI at LMMS tick resolution;
gain envelopes follow that tempo map. This is a working
performance overlay, not a lossless general LilyPond/LMMS round trip.

The command below can regenerate the TimGM preview. TimGM is a small General MIDI
preview instrument, not a Steinway or an emulation of the original NeoPiano VST.
Reverb and chorus are disabled for a dry reference. No listening-based sound
quality assessment has been performed.

To import another compatible project or MusicXML:

```sh
uv run bby import-lmms BBY_A/bby_a1.mmpz -o scores/new-import.ly
uv run bby import-musicxml input.musicxml -o scores/imported.ly
uv run python -m unittest discover -s tests -v
```

## Import fidelity

The canonical project uses LMMS 1.2.2 and 4/4, with 837 right-hand, 841 left-hand,
and 243 prelude (`Trial`) notes. Its tempo map starts at 120 BPM, changes to 180,
then slows to 144. Muted tracks and patterns are excluded. All 1,921
note pitches, onsets and durations survive LilyPond MIDI compilation exactly,
including overlapping unisons and an unusual 13-tick duration; velocities are
restored exactly. The importer keeps 48 LMMS ticks per quarter without quantizing.

Independent overlapping voices use separate MIDI staves/channels, grouped by
source track. This avoids LilyPond merging same-pitch notes. This is an
audio-oriented import; conventional two-staff engraving can be arranged later.
LMMS has chromatic note keys rather than enharmonic spellings, so flat spellings
in `.ly` are generated choices, not recovered authorial notation.

Pitch follows LMMS 1.2.2's **VST playback** mapping: stored key + 57 - base note,
plus applicable master pitch. Here all active piano tracks use base note 45, so the
shift is +12. Note velocity follows `min(127, floor(note_volume * 63 / 100))`.
LMMS's old MIDI exporter adds an additional octave workaround; it is not used.
Reference implementation:
[InstrumentTrack::masterKey](https://github.com/LMMS/lmms/blob/v1.2.2/src/tracks/InstrumentTrack.cpp),
[Note::midiVelocity](https://github.com/LMMS/lmms/blob/v1.2.2/include/Note.h),
[RemoteVstPlugin MIDI forwarding](https://github.com/LMMS/lmms/blob/v1.2.2/plugins/vst_base/RemoteVstPlugin.cpp).

The original Windows NeoPiano plugin, its saved state, and effects are not
recreated. Volume automation uses LMMS step/linear curves as linear gain on
each hand's rendered stem, evaluated at LMMS tick resolution. The importer is
scoped to these piano projects; it rejects detuning, step notes, nonzero pitch/pan,
and cubic automation curves. It is not a
general-purpose LMMS project converter.

## A1 piano-only render

`compose/bby_a1/bby_a1.ly` is the piano-only working import of the canonical
`BBY_A/bby_a1.mmpz`. It contains the active `Right`,
`Left`, and `Trial` piano tracks (1,921 notes, including the prelude), excluding
muted tracks and patterns. The cello and violin tracks remain excluded.

```sh
uv run bby render compose/bby_a1/bby_a1.ly \
  --soundfont /usr/share/sounds/sf2/TimGM6mb.sf2 \
  -o build/audio/bby_a1-timgm.wav
```

A1 starts at 120 BPM, changes to 180, then slows to 144. Its tempo interpolation
is sampled per LMMS tick and truncated to integer BPM, following
[LMMS 1.2.2's integer model](https://github.com/LMMS/lmms/blob/v1.2.2/include/AutomatableModel.h).
All 1,921 note events and 38 MIDI tempo events pass round-trip checks. The audio
includes the release tail and lasts 298.388 seconds.

The `RightVol` patterns in A1 contain no target object IDs, so they are
disconnected and are not applied; the right hand uses its stored 68.0068% gain.
Connected left-hand gain automation is preserved. The original NeoPiano sound
is replaced with TimGM acoustic grand, with no added reverb or chorus.

See [instrument research](docs/instruments.md) for sample libraries and engine choices.

The selected *Space Battleship Yamato / Star Blazers 2199* recording, local
vocal/instrumental stems and editable LilyPond transcription draft are documented
in [compose/space-battleship-yamato](compose/space-battleship-yamato/README.md).

## Refined A1 X edition

[BBY A1 X](compose/bby_a1_x/README.md) is the accepted, more delicate piano
variation. On 2026-10-23 the composer confirmed that continuous v5 preserves most
of the original intentions and is a better version. Continuous v8 carries the
subsequent transition and tempo refinements, and interweaves the late C–C–C–E♭–G
march with its inner figures. A continuing bass and a reshaped scale entrance
smooth the handoff near 4:35. The v5 missing-attack fix remains. The LilyPond score, performance
sidecar and render scripts are in `compose/bby_a1_x/`. The
[validation records](bkp/records/bby_a1_x/) accompany the archived reports.

The [engine-specific attack preference](notes/piano-attack-preferences.md)
keeps mp–mf as the predominant recorded colour, with smooth intermediate
blends and justified excursions. [The structure report](notes/bby-a1-x-structure-and-style.md)
describes the form and the Scarlet Scarf interlude. Rendered audio, private
sample libraries, tool installations and scratch workspaces remain ignored;
the repository contains the editable sources and reproducibility records. The
latest complete MP3/WAV renders are additionally backed up as versioned GitHub
release assets; see [the version index](VERSIONS.md).

[BBY A1 X1 — Marcia ibrida](compose/bby_a1_x1/README.md) now combines a
piano march with metal-inspired syncopation and open-fifth riffs in
later repetitions. Fuller chordal melody and octave reinforcement retain X's
complete singing line; the third return is broader at 152 BPM (around 3:49
in the latest render after the slower recollection).
Hybrid v5 keeps the lower flowing prelude, E-flat accents, clear Scarlet Scarf
and broader bass touch. It strengthens transition continuity, restores selected
A1 runs, slows the short recollection to interlude pace, and lowers the higher
second-repeat melody by an octave. Its late march now also interweaves melody
and accompaniment over a firmer pulse, with a supported scale handoff.
Both new renders await composer audition.
