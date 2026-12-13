# BBY A1

The editable LilyPond score is [bby_a1.ly](bby_a1.ly). This is the composer’s
original piano adaptation of *Space Battleship Yamato* in C minor.

Keep [bby_a1.performance.json](bby_a1.performance.json) beside the score: the
audio workflow uses it to restore note velocities, MIDI voice assignments and
LMMS volume automation. The read-only canonical import source remains
`BBY_A/bby_a1.mmpz` at the repository root.

From the repository root, compile and render the working score with:

```sh
uv run bby render compose/bby_a1/bby_a1.ly -o build/audio/bby_a1.wav
```

The accepted production render is **Piano in 162 mf-cap-resonance-v5**.
The [MP3](../../build/audio/bby_a1-piano162-mf-cap-resonance-v5.mp3) and
[WAV](../../build/audio/bby_a1-piano162-mf-cap-resonance-v5.wav) come from
the native [LMMS workflow](../../docs/production.md). The command above
produces a preview. See the [original render report](../../bkp/records/bby_a1/bby_a1-piano162-mf-cap-resonance-v5.json).

## Studio v6

[MP3](../../build/audio/bby_a1-studio-v6.mp3) · [24-bit WAV](../../build/audio/bby_a1-studio-v6.wav) ·
[Listening page](../../notes/bby-a1-listen.html) · [Pitch and performance notes](../../notes/bby-a1-piano-and-voice.md)

This listening edition keeps the score, touch and LMMS automation. The
[renderer](render.py) verifies the editable score against the original project
before rendering from LMMS. It uses a [new Piano in 162 mapping](../../src/bby_compose/a1_piano.py),
shorter bass releases, narrower stereo and room reflections. The aligned
`BBY_A/bby_main.mp3` provides smoothed frequency-band and dynamics targets
during mastering. The output contains only the freshly played piano and its
reflections. This comparison is specific to the original A1 arrangement.

After the [production setup](../../docs/production.md#rebuild-the-three-current-editions),
run from the project root.

```sh
uv run --locked python compose/bby_a1/render.py
```

Intermediate material goes to `build/bby_a1-studio-v6/`. The native render
report describes the take before room processing and equalization. The
accepted v5 WAV and MP3 stay in place. The separate composition
[Signal and Answer](../bby_a1_signal/) uses the same instrument with its own
performance and no reference recording.
