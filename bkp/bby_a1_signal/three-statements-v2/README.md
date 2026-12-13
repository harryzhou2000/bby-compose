# BBY A1 · Signal and Answer · three statements v2

[Editable score](bby_a1_signal.ly) · [Piano PDF](../../local/bby_a1_signal/three-statements-v2/signal.pdf) · [MP3](../../local/bby_a1_signal/three-statements-v2/bby_a1-signal-and-answer.mp3) · [24-bit WAV](../../local/bby_a1_signal/three-statements-v2/bby_a1-signal-and-answer.wav)

The [current edition](../../../compose/bby_a1_signal/) adds a fourth statement.
This saved score and its local audio capture the version before that revision.

A C minor piano solo in 173 bars, about 5:09. The song makes three complete
passes through the vocal line. Listen for the two sixteenths and three eighths
of A1’s final five Cs. They first appear low on G, break into the march,
and eventually set the two hands racing against each other.

## Playing the piece

| Bars | Entry | What to bring out |
| --- | --- | --- |
| 1–8 | 0:01.50 | Let the high sextuplet fall through the hand. Keep the answering taps in bar 4 dry. |
| 9–18 | 0:16.03 | Give the trumpet to the top of the chord. Its last G rings over the change to the marching bass. |
| 18–49 | 0:34.46 | **I.** Start the song on the two pickup Gs. Keep D–D–C, four Cs before E♭ and the slight broadening over the triplets. Expose the G–D–D–B♭ at bar 46. |
| 50–57 | 1:31.69 | Let E♭ and E natural alternate in the fading brass. The last five Gs turn the fade into a pickup. |
| 58–61 | 1:46.10 | Play the five taps against the moving line, then trade hands. |
| 62–93 | 1:53.21 | **II.** Sing an octave lower. The bass steps down C–B–B♭–A. Use A1’s D–E♭–C in bar 65 and five Cs, F–G–F and C–E♭–G over a walking bass in bars 72–74. Keep the eighths straight. |
| 94–97 | 2:45.29 | Answer the TV ending with A1’s high C–C–D–C–G. Let F♯ colour the D chord before returning to C minor. |
| 98–119 | 2:52.56 | *Scarlet Scarf* opens out over sustained chords. At 3:21.53, play A1’s departure more broadly over a very quiet bass. |
| 120–133 | 3:37.01 | Let the taps lead first. Accelerate through the broken chords. At 3:50 the hands exchange runs, sweep apart in contrary motion and land together on G. |
| 134–165 | 4:00.37 | **III.** Open in octaves. Give the tune to the left hand at 4:23.71. Project A1’s F–F–A♭–C in bar 153 and three Fs in bar 155. Take the tune back upstairs at 4:39.12. |
| 166–173 | 4:53.56 | Bring back A1’s dotted five Cs, then compress them into the closing signal in three octaves. Leave the silence clean. |

Entries refer to the first gesture described, including pickups. The
[offline comparison](../../../notes/bby-a1-listen.html) follows the same beat
when switching between the TV recording and the first statement in passages
02–06 and 12. See the [pitch and rhythm notes](../../../notes/bby-a1-piano-and-voice.md)
and the [earlier short version](../short-v1/).

## Build and check

After the [piano setup](../../../docs/production.md#rebuild-the-three-current-editions),
run from the project root.

```sh
uv run --locked python bkp/bby_a1_signal/three-statements-v2/render.py
```

The score contains both hands, articulations, dynamics and timing. The first
printed metronome marks are rehearsal guides. Playback follows all 51 tempo
events in the [TV score](../../../compose/space-battleship-yamato/opening.ly), offset by
15.500 s. The trumpet sounds one octave higher and the vocal two octaves
higher. Each subsequent return takes its own tempo.

[The renderer](render.py) compiles both scores and checks the top note of
the hand carrying the tune against the TV MIDI, including attack and
articulated length. It checks 43 trumpet attacks and 106, 109 and 106
melody attacks in order, allowing the written A1 changes in the returns.
Across 2,592 key strikes, neither hand has to sustain a span wider than
an octave. This check covers simultaneous reaches. The fast jumps and
octave passages still need a pianist’s judgement.

The renderer balances velocities and saves `signal-performance.midi` beside
the score MIDI and PDF under `build/bby_a1_signal-three-statements-v2/`. It plays the MIDI
directly through the project’s sfizz library so fractional tempos survive
to the 48 kHz playback clock. The instrument shares A1 Studio’s samples,
tuning, releases and room. A stronger response to velocity gives the
soloist room to play quietly under the melody. No recorded guide is mixed in.
