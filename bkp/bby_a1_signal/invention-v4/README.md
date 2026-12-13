# Signal and Answer · Invenzione v4 (archived)

[Editable score](bby_a1_signal.ly) · [Piano PDF](../../local/bby_a1_signal/invention-v4/signal.pdf) · [MP3](../../local/bby_a1_signal/invention-v4/bby_a1-signal-and-answer.mp3) · [24-bit WAV](../../local/bby_a1_signal/invention-v4/bby_a1-signal-and-answer.wav)

A piano solo in 191 bars, about 6:09. Four statements of the song stay
in C minor and change the roles of the hands. A1’s five closing strokes first
appear quietly on G in the bass. They stretch to fill a whole bar before
the last return, then snap back into their original rhythm at the end.

## Playing the piece

| Bars | Time | What to bring out |
| --- | --- | --- |
| 1–8 | 0:01.50 | Let the high sextuplet fall through the hand. Keep the answering taps in bar 4 dry. |
| 9–18 | 0:16.03 | Give the trumpet to the top of the chord. Its last G rings over the change to the marching bass. |
| 18–49 | 0:34.46 | **I.** Begin with both pickup Gs. Keep D–D–C, four Cs before E♭ and the broadening over the triplets. Leave G–D–D–B♭ exposed in bar 46. |
| 50–61 | 1:31.69 | Pass from the brass cadence into a descending phrase over moving bass. Bring the upper line down towards the tenor. |
| 62–93 | 1:54.70 | **II.** Sing an octave lower over the broken chords. Keep A1’s D–E♭–C in bar 65. Play five Cs, F–G–F and C–E♭–G over a walking bass in bars 72–74. |
| 94–97 | 2:49.85 | Answer the TV ending with A1’s high C–C–D–C–G. Let F♯ colour the D chord. |
| 98–111 | 2:57.12 | Play *Scarlet Scarf* as one long phrase. Let the first chords ring through the rests, then move gently under the long notes. |
| 112–143 | 3:26.08 | **III. Invenzione.** Keep the soprano singing over the thumb. The first two Gs enter at 3:27.96. The bass answers them a bar later. At 3:51.08 let the bass accent 3+3+2 against the four Cs. At 4:02.41 keep the tune in even eighths against the left-hand triplets. |
| 144–151 | 4:42.78 | Let the inner voice settle on C. Play the descending dotted figure over C. Let the five broad strokes rise into the dominant. Catch the deep G with the pedal at 4:57.16. |
| 152–183 | 5:00.35 | **IV.** Project the octaves over the ringing bass. Give the tune to the left hand at 5:23.68. Keep A1’s F–F–A♭–C and repeated Fs clear in bars 171 and 173. Return to the treble at 5:39.10. |
| 184–191 | 5:53.54 | Bring back A1’s dotted five Cs. Finish with both hands together in three octaves, then release cleanly. |

Compare this take with the [current score](../../../compose/bby_a1_signal/)
in [passage 18](../../../notes/bby-a1-listen.html#signal-18). The links above
point to local copies of the original performance. Rebuilding writes to
`build/bby_a1_signal-invention-v4/` and leaves the current score and audio alone.

## Build and check

After the [piano setup](../../../docs/production.md#rebuild-the-three-current-editions),
run from the project root.

```sh
uv run --locked python bkp/bby_a1_signal/invention-v4/render.py
```

The first printed metronome marks are rehearsal guides. The MIDI follows
all 51 tempo events in the [TV score](../../../compose/space-battleship-yamato/opening.ly),
offset by 15.500 s. The trumpet sounds one octave higher and the vocal two
octaves higher.

[The renderer](render.py) compares the melody to the TV transcription.
It checks the 43 trumpet notes, then the pitch, onset and articulated length
of 106, 109, 106 and 106 melody notes in statements I through IV, allowing
for the written A1 changes. In III it follows the soprano through the
independent attacks of the inner voice. The tune keeps the TV score’s rhythm
at the variation’s own tempos of 96 and 106 beats per minute.
There are 2,814 key strikes. Both hands stay within an octave when holding
notes simultaneously. The check leaves the feasibility of fast jumps to
the pianist.

The renderer saves a separate `signal-performance.midi` with balanced
velocities and damper pedal changes in `build/bby_a1_signal-invention-v4/`. Direct
sfizz playback preserves fractional tempos at 48 kHz. The pedal clears
with the harmony. In III, clear the pedal on each beat of the triplets
and lift it entirely for the displaced accents. The two bars around the final low G each take one
long pedal. The piano shares A1 Studio’s samples and tuning, with stronger
resonance and a little more room sound. No guide recording is mixed in.
