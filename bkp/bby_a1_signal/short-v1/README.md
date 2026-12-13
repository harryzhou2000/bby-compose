# BBY A1 · Signal and Answer · short v1

[Editable score](bby_a1_signal.ly) · [Piano PDF](../../local/bby_a1_signal/short-v1/signal.pdf) · [MP3](../../local/bby_a1_signal/short-v1/bby_a1-signal-and-answer.mp3) · [24-bit WAV](../../local/bby_a1_signal/short-v1/bby_a1-signal-and-answer.wav)

A 64-bar solo piano variation in C minor after the original BBY A1 arrangement.
The final five Cs of A1 give this piece its rhythm. Two sixteenths and three
eighths fit into two beats. Play the first pair together as a gesture, give
the last attack a little weight and leave the silence clean.

| Bars | Time | What to bring out |
| --- | --- | --- |
| 1–8 | 0:00 | Let the high sextuplet fall through the hand. The left hand answers with five taps in bar 4. |
| 9–20 | 0:16 | The top voice sings A1's D–E♭–C in bar 13. The lower one answers D–D–C in bar 14, the turn heard in the TV song. |
| 21–36 | 0:32 | Count the five Cs before E♭–G. Keep the short left-hand figures light as the answering rhythm changes hands in bars 29–32. |
| 37–44 | 0:53 | A brief quotation of *Scarlet Scarf* turns down into a new answer. Let the five taps in bar 40 sound distant. |
| 45–52 | 1:09 | The left hand sings alone for two beats before the upper figures enter. Keep the tune in front through the rising run. |
| 53–64 | 1:22 | Broaden the last call over the running bass. Leave the upper reply exposed in bar 60. The five taps finally land together on C in three octaves. |

## Build

After the [piano setup](../../../docs/production.md#rebuild-the-three-current-editions), run from the project root.

```sh
uv run --locked python bkp/bby_a1_signal/short-v1/render.py
```

The LilyPond file contains both hands, dynamics, articulations and tempo.
[render.py](render.py) balances the chord voices and the answering hand.
It compiles the printable PDF and MIDI, rounds the articulated releases to
the LMMS grid, and checks the notes and tempo after conversion. All onsets
fall on the original grid. The instrument and room are shared with A1 Studio
v6. This variation uses no audio guide or additional performance file.

The first edition has 425 right-hand and 367 left-hand strikes. The widest
simultaneous chord in each hand is an octave. The reach check covers
simultaneous notes only. The recorded performance lasts about 1:43.
The archived script sends new renders to `build/bby_a1_signal-short-v1/`.
The links above point to the saved local files in `bkp/local/`.
See the [three-statement version](../three-statements-v2/) and [current score](../../../compose/bby_a1_signal/).
