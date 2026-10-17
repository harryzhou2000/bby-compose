# BBY A1

The editable LilyPond score is [bby_a1.ly](bby_a1.ly). This arrangement is based
on *Space Battleship Yamato* in C minor.

Keep [bby_a1.performance.json](bby_a1.performance.json) beside the score: the
audio workflow uses it to restore note velocities, MIDI voice assignments and
LMMS volume automation. The read-only canonical import source remains
`BBY_A/bby_a1.mmpz` at the repository root.

From the repository root, compile and render the working score with:

```sh
uv run bby render compose/bby_a1/bby_a1.ly -o build/audio/bby_a1.wav
```

The accepted Piano in 162 production render and its native LMMS workflow are
documented in [production.md](../../docs/production.md).
