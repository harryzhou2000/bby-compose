# Signal and Answer · Orchestra

[Watch with the score](../../build/bby_a1_signal_orchestra/signal-and-answer.mp4) ·
[Listen in MP3](../../build/bby_a1_signal_orchestra/audio/mix.mp3) ·
[24-bit WAV](../../build/bby_a1_signal_orchestra/audio/mix.wav) ·
[Conductor’s PDF](../../build/bby_a1_signal_orchestra/score.pdf) ·
[Editable LilyPond](../../build/bby_a1_signal_orchestra/score.ly)

One movement in C minor, after the [241-bar piano edition](../bby_a1_signal/)
at `e85d0af`. Themes by Hiroshi Miyagawa. The four statements share one tempo
map and a recurring five-note rhythm. Listen for that rhythm first in the
short cello bows in bar 4. It passes under the arpeggios in III, drives the
exchanges in the development and closes the piece in bar 241.

A solo violin opens the piece and returns in the development and IV.
The rest of the orchestra comprises flute, oboe, clarinet, bassoon, two
horns, trumpets with a solo part, trombone, timpani, snare, bass drum,
cymbals, harp and five string sections. The string bass uses an octave clef. The PDF has rehearsal
bookmarks. The film follows the piano reduction, with the current
full-score page above the music and the playing instruments highlighted
below. All audio comes from the orchestral players.

## Listening guide

| Time | Bar · PDF page | What to follow |
| --- | --- | --- |
| 0:01.50 | 1 · 1 | *Scintillante* means “shimmering.” Hear six notes in one bow on solo violin. The other strings enter in bar 2 and the harp in bar 5. |
| 0:16.03 | 9 · 2 | In *Fanfara* the trumpets lead the calls over two horns. The trombone, snare and timpani pick up the piano’s bass rhythm in bars 15–16. |
| 0:34.46 | 18 · 2 | **I** opens with the snare leading into two Gs in violas, horn and first violins. The trombone answers under the held C and G in 20 and 22. |
| 0:44.05 | 24 · 3 | Triplets rise through the brass. In 26–27 the flute and oboe drop from E to E♭ while bassoon and strings turn from G to F♯ twice. |
| 0:58.80 | 32 · 4 | The horn and oboe lift B♭ to B natural, then the violins pick up the tune an octave higher. |
| 1:08.01 | 37 · 4 | The flute answers the oboe. Listen for four quick C–D replies in 40, then two sharp chords and the exposed snare. |
| 1:24.35 | 46 · 6 | The solo trumpet emerges from the flute ascent. The brass and cymbals answer on beats two and three of 47. |
| 1:31.69 | 50 · 6 | The cellos hold C, B♭, A♭ and G under changing woodwind colours. |
| 1:53.38 | 62 · 7 | **II. Con moto** puts the cellos in the foreground. Bowed basses and bassoon sustain the open intervals that the piano catches with its pedals. |
| 2:53.48 | 96 · 11 | The pulse halves. Let the three long notes lead straight into the clarinet’s *Scarlet Scarf* at 3:00.76. |
| 3:29.72 | 112 · 12 | **III. Onde** passes the octave changes among solo winds and strings. The harp and short bows keep the sixteenths moving beneath them. |
| 4:46.42 | 144 · 16 | **Sviluppo** starts with a rising sixth. Hear the 3+3+2 rhythm against triplets, then the bassoon and cello answering the high winds. At 6:11 the flute climbs to the solo violin’s opening sextuplet. |
| 6:32.19 | 192 · 22 | **IV. Ritorno** opens with short bass strokes and a reply from the solo violin. At 6:53.86 find the five Cs in the cellos, then an octave higher in the violas. |
| 7:10.52 | 215 · 24 | A horn shades the clarinet’s G–G–C before the violas answer in 218. A horn carries the inner tune in 227 before the high strings take over. |
| 7:43.86 | 235 · 26 | Follow the horn’s rising sixth inside the final rolls. The chord fades before the five closing strokes at 7:53.86. Winds and brass catch the second stroke between bows. |

The first statement takes its orchestral cues from 0:46–1:40 of the
[Japanese instrumental performance](https://www.youtube.com/watch?v=eXRYXIT7c2w&t=46s).
The replies are an adaptation by ear, down a whole step from D minor.
They follow the piano edition’s phrase lengths, including the return to
the interlude. The recording is only a listening reference.

## Rebuild from the repository root

Use the [local orchestra setup](../breakwater/README.md#render) for
LilyPond 2.26, the pinned sfizz submodule and the VPO wave and SFZ packages.
Install FFmpeg and FFprobe. The film also uses Fontconfig, Lato, Liberation
Serif and DejaVu Sans Mono. The build compiles the piano, A1 and reference
material from this checkout. It needs no prior piano audio or piano samples.

```sh
uv sync --locked --extra video
uv run --locked --extra video python compose/bby_a1_signal_orchestra/render.py --jobs 8
uv run --locked --extra video python compose/bby_a1_signal_orchestra/video.py
```

The first command after setup writes the score, MIDI, player map, WAV, MP3
and render report under `build/bby_a1_signal_orchestra/`. The video command
adds the chaptered MP4 there and checks the audio and cursor. All generated
files stay outside Git. On a smaller machine omit `--jobs 8` to render
serially. Parallel rendering uses about 6 GB of temporary disk for the full
work. Each player keeps its own sfizz instance through the end of its
release. The stereo sum receives one room response and one gain adjustment.
VPO randomizes attack and tuning slightly between takes.

For a score without audio use `--score-only`. For a single listening excerpt
add `--section onde` to the render command. The other choices are `opening`,
`tenor`, `development` and `ritorno`. Each excerpt starts on its own downbeat,
uses the tempo already in force and gets its own peak normalization. Use the
complete recording to judge transitions. Optional `--stems` retains the
individual float WAVs.

## Editing and verification

| Source | Responsibility |
| --- | --- |
| [reduction.ly](reduction.ly) | Shared piano source for the orchestra and the score cursor |
| [opening.py](opening.py) | Bars 1–49, prelude, fanfare and I |
| [tenor.py](tenor.py) | Bars 50–111, interlude, II and *Scarlet Scarf* |
| [onde.py](onde.py) | Bars 112–143, III |
| [development.py](development.py) | Bars 144–191, *Sviluppo* |
| [ritorno.py](ritorno.py) | Bars 192–241, IV and the coda |
| [score.py](score.py) | Piano attacks, tune assignments, ranges and overlap checks |
| [engrave.py](engrave.py) | Concert notation, page turns and LilyPond MIDI verification |
| [render.py](render.py) | Desk placement, articulation, expression curves and performance MIDI |
| [video.py](video.py) | Listening cues, score pages, instrument activity and synchronization |

Edit the five section files for changes that should survive a rebuild.
`s.play` assigns a piano note to a player. `s.add` writes a separate line.
Positions and spans use 48 ticks per quarter and 192 ticks per bar.
The reduction selects the second reading of each `\withReply` in the piano
score. This keeps all 4,241 original attacks at their exact pitches and
positions. In I, `opening.py` assigns the intervening phrases to the players
so the solo piano’s new inner voices would double them.
Doublings and independent voices bring the total to 6,079 notes. The
compiled conductor MIDI must reproduce the full written duration of
every note and all 83 tempo events. The player MIDI shortens releases by
articulation and sends bow and breath dynamics to the Performance patches.

The exported `score.ly` can also be edited and compiled on its own. Copy it
elsewhere before making manual changes. The performance uses the named
tracks of `players.midi` and `players.orchestra.json` through the repository’s
[orchestra renderer](../../src/bby_compose/orchestra.py). A generic MIDI
player may merge the instruments onto one channel.

```sh
uv run --locked --extra video python -m unittest tests/test_orchestra.py tests/test_signal_orchestra.py
uv run --locked --extra video python compose/bby_a1_signal_orchestra/video.py --check-only
```
