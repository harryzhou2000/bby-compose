# Breakwater

[Score](breakwater.ly) · [Instrumentation](breakwater.orchestra.json) · [Renderer](../../src/bby_compose/orchestra.py) · [sfizz interface](../../src/bby_compose/sfizz.py)

An eight-bar study in D major. The oboe enters over harp arpeggios and plucked
lower strings. The flute answers in bar 2. The snare leads into the trumpet
entry and the full brass chord at bar 5. Listen for the second violins changing
from pizzicato to short bow strokes, then to sustained bows. The final cadence
slows in two steps.

## Render

Use the project-local LilyPond and sfizz builds. On a fresh checkout run
`uv sync --locked`, `uv run --locked python scripts/bootstrap_tools.py` and
`uv run --locked python scripts/bootstrap_sfizz.py` with the pinned
`vendor/sfizz` submodule initialized. For this score, extract the
[Virtual Playing Orchestra](https://virtualplaying.com/virtual-playing-orchestra/)
3.2 wave files and both 3.3 SFZ packages into `instruments/` so that
`Virtual-Playing-Orchestra3/libs/` sits beside `Strings/`, `Brass/` and the
other instrument folders. The archive and installed recordings stay outside
Git. The local installation includes a source manifest and file checksums.

From the repository root, choose a fresh output directory for each take.

```sh
uv run --locked python -m bby_compose.orchestra compose/breakwater/breakwater.ly \
  -o build/orchestra/breakwater --stems --mp3
```

The command creates a 48 kHz, 24-bit stereo `mix.wav`. The optional `--mp3`
uses FFmpeg at 320 kbps. `--stems` saves aligned stereo float WAVs after each
part's gain and pan. The renderer sums these, adds one shared room response
and scales the whole mix to a sample peak of −1.3 dBFS. It waits for each
sampler to release, with a 20-second timeout after the score ends. The room
response adds 1.5 seconds beyond the dry stems.

The output includes the compiled `score.midi`, the augmented `performance.midi`,
a native `sfizz.log` and a `render.json` with hashes, event counts, peak levels
and remaining voices. The performance MIDI uses the same track-based routing
as the score. A generic MIDI player can merge the tracks onto a single
instrument and play the switches as notes. Use the rendered audio for listening.
VPO randomizes some attacks and tuning, so separate takes can differ.

## Write another score

Give each LilyPond staff a unique name, such as `\new Staff = "Horn I"`.
Use concert pitches, including sounding octaves for bass and piccolo.
For unpitched percussion write the trigger notes from the patch's key map.
The score's `midiChannelMapping` lets 20 named tracks reuse channel 0.
Each track has its own sfizz instance, even for the two horns that use the
same patch. A synchronous MIDI file with one channel per named part also
works as input. Tempo can come from a separate conductor track.

Use a companion `<score>.orchestra.json` or pass `--mapping PATH`. A minimal
one-part file looks like this.

```json
{
  "room": 0.25,
  "parts": {
    "Violins I": {
      "sfz": "Strings/1st-violin-SEC-PERF-KS-C2.sfz",
      "gain_db": -2,
      "pan": -0.45,
      "cc1": [[0, 75], [3, 108], [7, 88]],
      "switches": [[0, 41], [4, 36]]
    }
  }
}
```

- `sfz` is relative to the VPO installation or `--bank PATH`. MIDI program
  changes are ignored. Name every sounding track in the mapping.
- `gain_db` and `pan` default to zero. Pan scales the stereo channels from
  −1 (left) through 0 (center) to +1 (right). `room` is a shared wet gain
  between 0 and 1, default 0.24.
- `cc1` pairs a time in quarter notes, counting from zero, with a modulation
  wheel value from 0 to 127. The renderer interpolates between points in
  score time. Performance patches use this to vary dynamics during a held
  note. On Standard patches velocity usually sets loudness. Supply CC1 in
  the mapping or the source MIDI, choosing one per part.
- `switches` pairs the same time unit with a MIDI key. Here F2 (41) selects
  pizzicato and C2 (36) restores the normal Performance sound at bar 2.
  Use the exact keys for the selected patch. The renderer sends the switch
  before any simultaneous attack and releases it one tick later.
- Other MIDI controllers, pitch bend and aftertouch pass through per track.
  The tempo map drives all parts at the same sample clock. The two Signal and
  Answer piano scripts remain separate.

Run `uv run --locked python -m unittest discover -s tests -p test_orchestra.py -v`
to test timing, routing, independent controllers and the installed orchestra.
The integration test needs the SFZ library, LilyPond and VPO. The known
`group_label` metadata warning is recorded per patch. Other unsupported
opcodes fail the render. Loader priority warnings on this host are captured
in the native log.
