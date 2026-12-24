# BBY A1 · The piano and the voice

[Listen passage by passage](bby-a1-listen.html) · [Studio v6](../build/audio/bby_a1-studio-v6.mp3) · [Signal and Answer](../compose/bby_a1_signal/)

A1 sounds to me like a **concert paraphrase of a march**. It has a very
particular way of making a piano sound like a band. One hand holds a long
line while the other insists on the beat. Then the hands trade places.
The impact comes as much from what stops as from what starts. Listen to
the empty space after the falling treble in the prelude, or the instant
change of weight at 1:32.

## Where the melody changes

I compared the [TV vocal staff](../compose/space-battleship-yamato/opening.ly)
with the first complete statement in [A1](../compose/bby_a1/bby_a1.ly),
bars 16–62. The earlier arpeggios already outline the theme. The exposed
statement makes the syllables and the piano's extra attacks easier to compare.
The reference here is the edited concert score. Its rhythm follows the TV
opening, with pitches checked against the [two instrumental versions](../compose/space-battleship-yamato/melodies/#phrase-by-phrase). The singer slides between
notes and uses vibrato, so a written note is a reading of the line.

I used X's labelled Cantabile voice to identify the melody inside A1's chords.
Every one of those 107 events matches a right-hand A1 event in pitch, start
and length. The edited vocal line has 109 attacks. The counts exclude doublings,
and the following comparisons set octave changes aside unless specified.

| TV bars · sound time | A1 bars · sound time | Voice / piano attacks | What changed |
| --- | --- | ---: | --- |
| 10 beat 4–19 · 0:18.96 | 16–27 · 0:29.33 | 24 / 24 | All 24 notes agree two octaves apart. D–E♭–C–G begins at 0:24.20 in the TV score and 0:35.00 in A1. The singer touches E♭ briefly as the pitch turns down to C. A1 repeats the phrase in bars 67–68 and 149–150. |
| 20–24 before the pickup · 0:36.00 | 28–36 · 0:45.33 | 26 / 28 | Four repeated Cs become five twice. Both scores have the dotted F–G–F–E♭. Both ascents use C–E♭–G, as in the low strings of *Sorrow*. |
| 24 beat 4–33 · 0:44.70 | 37–48 · 0:57.33 | 30 / 27 | Two G–G pickups each become one held G. A second B♭ disappears at the C arrival. Both scores play F–F–A♭–C. A1 replaces the later F–E♭–F with three Fs. |
| 34–41 · 1:01.65 | 49–62 · 1:13.33 | 29 / 28 | The same F–G–F turn returns. The larger rewrite starts at A1 bar 53. The two versions meet again on E♭–D–C. |

**The G in F–G–F.** I originally wrote an eighth rest after F because the
singer loses the clear pitch on the consonant. Both [instrumental scores](../compose/space-battleship-yamato/melodies/)
give G–A–G in D minor, equivalent to F–G–F in C minor. A1 bars 30 and 51
settle the rhythm for the piano. The two middle Gs in the TV score are
editorial, included in the counts above. The [listening example](../build/yamato-ear/melodies/turn.html)
compares the recordings, the transcriptions and both piano takes.

The last answer differs across all three readings. Octave doublings are omitted.

| Passage | Lead pitches |
| --- | --- |
| Edited song, bars 36–37 | C D E♭ C · F F A♭ G |
| A1 bars 53–56 | C E♭ D B♭ · E♭ A♭ G |
| TV vocal, bars 38–40 | G D D B♭ · E♭ D C |
| Edited song, bars 38–40 | G D E♭ D B♭ · E♭ D C |
| A1 bars 57–61 | C C D C G · E♭ D C |
| Both instrumental versions, down a whole step | D E♭ D B♭ · E♭ D C |

In A1 bar 60 the F♯ under D makes a D-major chord. Resolve it straight to
C minor and the cadence has a defiant edge. In the original LMMS import
the F♯ is spelled G♭. The unaccompanied vocal call gets much of its force
from the band going silent. Those are different ways to make the title land.

### Where the beat changes

- The TV march moves around 130–135 quarter notes per minute, with local
  broadening. A1 goes from 120 to 180 at bar 15 and eases to 144 across
  bar 110. Compare the subdivisions. The TV pickup uses eighths about 230 ms
  apart. A1 uses quarters 333 ms apart, so the individual steps are broader.
- The first sung C arrives at 0:19.42 and waits about 1.13 s for the next C.
  A1 arrives at 0:30.00 and waits 1.00 s. The G–G pickup returns 3.65 s
  after the singer's first pickup and 4.00 s after the piano's.
- In the first march, count the attacks from the start in quarter-note beats.
  TV bar 20 puts C on **0, ¾, 1½, 2** and E♭ on **2½**. A1 bars 28–29 put C
  on **0, 1½, 2, 3, 4** and E♭ on **5**. The fifth C includes a new bar-line
  accent. Moving everything with one tempo adjustment would miss this.
- The TV title gesture G–D–B♭–C occupies about **7.44 s** before the next verse.
  A1 gives each pitch a full bar at 180, **5.33 s** in total. A1 then spends
  **12.00 s** on the first march against **8.70 s** in the song.
- The first complete piano statement lasts **62.67 s** to the low return.
  The corresponding sung span is **57.23 s** to the start of the band ending.
  The piano develops the tune again, quotes *Scarlet Scarf*, and returns
  with a new distribution of parts.

## What the LMMS recording tells us

The file [bby_main.mp3](../BBY_A/bby_main.mp3) follows the A1 form despite
its filename. The project named `bby_main.mmpz` has two active hands, 1,661
notes and a 160 BPM opening. The MP3 has the cascading prelude, the A1
section timings and five final attacks. Its 5:24.57 runtime includes about
28 seconds after the music dies away. This is evidence of musical alignment,
not proof of which project revision was exported.

The LilyPond import matches all 1,921 A1 notes, velocities and 38 tempo events.
I compared successive passages of the MP3 with the original v5 WAV using
spectral attack strength in 2 ms steps. The MP3 lagged by 50–56 ms, with
no accumulating drift. This includes any MP3 delay. I used a 53 ms offset
for comparison and left the piano tempo intact.

The saved LMMS project names the Windows NeoPiano plugin. Piano in 162 has
a different attack, tuning and stereo perspective. At 0:45 the quiet notes
on v5 sound rounder, with less of the little striking sound between the Cs.
At 1:32 the short bass notes are less distinct. At 2:59 the quiet left hand
sounds surprisingly heavy. The new take addresses those passages differently.

| Measurement | BBY_A MP3 | A1 v5 | Studio v6 |
| --- | ---: | ---: | ---: |
| Integrated loudness, LUFS | −17.1 | −18.8 | −18.0 |
| Side relative to mid, dB, first 295 s | −8.1 | −2.9 | −7.9 |
| First march, 0:45–0:57, 3.4–6.8 kHz energy deficit relative to MP3, level matched | 0 | 6.9 dB | 1.8 dB |
| Quiet bass, 2:59–3:15, 110–215 Hz excess relative to MP3, level matched | 0 | 5.0 dB | 0.3 dB |

The band measurements compare each band's share of total stereo power.
The listening page uses one gain setting per recording to match whole-track
loudness. The MP3 plays about 53 ms ahead on its own file clock when switching
between A1 recordings. Charts show score MIDI attack and release times, which
can differ slightly from the timing of sampled sound.

**Studio v6** is a proposed playback edition. It changes which samples respond
to quiet velocities, shortens low releases, adjusts tuning by register and
adds a small room. The MP3 supplies a time-varying guide to dynamics and
tone through smoothed frequency-band levels. All audio comes from the new
LMMS / sfizz performance and its room reflections. The master depends on that
guide and the two measurement rows are in-sample comparisons. Exact NeoPiano
timbre, phase and decay remain different.

## Signal and Answer

X opens by singing the tune softly and lets its phrases breathe. X1 gives it
heavier chord attacks and a syncopated drive. Both ease away at the end.
A1's most personal features to my ear are the racing treble, sudden empty
space, a surprisingly independent bass part, and that emphatic stop.

In [Signal and Answer](../compose/bby_a1_signal/bby_a1_signal.ly) the five closing
strokes of A1 become a recurring idea. In the first few bars they belong to
the bass. In bars 160–163 the hands take turns playing them against running sixteenths.
The last bar brings the two hands together on C.

| Entry | Where to listen |
| --- | --- |
| 0:01.50 · Scintillante | The eight bars of the first edition return. Hear the five low Gs in bar 4 and the quiet C before the fanfare. |
| 0:16.03 · Fanfare | The piano takes all 56 attacks from the TV trumpet. The TV clock starts 15.500 s into the piece. Listen for the octave turn at 0:21, four G–C–D calls at 0:27.49 and four D–F–G answers at 0:29.35. The C–G march enters under the long G at 0:31. |
| 0:34.46 · I | The first 109-note statement keeps the TV tempo map. At 1:20.75 hear C–D–E♭–C. At 1:24.35 the G pickup leads into the instrumental D–E♭–D–B♭. |
| 1:38.90 · Transition | The brass cadence opens into a descending phrase over broken chords, preparing the lower voice. |
| 1:54.70 · II | The tune drops an octave. D–E♭–C–G returns at 1:59.77. At 2:11 the low octaves alternate with chords beneath A1’s five Cs. At 2:36 the tenor keeps its rhythm while the answering chords move back an eighth. The title gets both endings, the instrumental turn at 2:42.79 and A1’s answer at 2:49.85. |
| 2:53.48 · Largamente | E♭–D–C each last as long as a bar of the preceding march. The bass rolls through all three chords and slows for the G–E♭ echo. |
| 3:00.76 · Scarlet Scarf | The opening chords sustain the line. The bass moves under the long notes, leaving the entire fourteen-bar phrase clear of the five taps. |
| 3:29.72 · III | In *Onde*, 41 melody notes go to the left hand and 68 to the right. The first G–G–C starts low. Its answer moves up an octave. After F–G–F, the right hand plays two Cs at 3:59.25 and the left echoes them an octave lower. At 4:06 the right hand reaches C6 and the left answers on C5. The G4–G5 exchange at 4:36 lifts the title call. |
| 4:46.42 · Sviluppo | *Sviluppo* means *development*. Listen for D–E♭–C–G in the bass under the rising sixth. At 5:13.58 D–E♭–D–B♭ flickers through the triplets under the A♭ tune. After A1’s five strokes pass between the hands, the chords at 5:44.44 carry C–D–E♭–C in an inner voice. |
| 5:54.01 · Lontano | The second idea moves to the bass. The cadenza takes C–D–E♭–C into the falling sextuplets of the prelude. The rising sixth contracts over low G at 6:16.77. |
| 6:32.19 · IV | A1’s alternating Gs and high replies return. At 6:53.86 the left hand plays five Cs in the rolling bass. The right thumb joins on all but the third. The hands meet an octave apart on F–G–F–E♭. At 7:00.52 the Cs move up an octave and the right hand takes their rhythm on G. |
| 7:10.52 · Hidden march | Where A1 holds G, both hands play the song’s G–G–C. The right thumb sustains C under the rocking fifth. At 7:15.52 the right hand picks out G–G–C in eighth notes while the left thumb takes the long C. Follow F–E♭–F in both hands on the way up to D. |
| 7:30.52 · Last march | The right thumb takes four Cs under the longer upper line. At 7:37.19 the melody rises to the top for C–D–E♭–C and F–F–A♭–G. The sixth returns inside the high E♭ at 7:47.19. A1’s five closing Cs sound at 7:53.86. |

On the [listening page](bby-a1-listen.html#signal-1), switch between A1 and
Signal during the prelude. [02](bby-a1-listen.html#signal-2) highlights D–E♭–C–G.
The phrase starts at 0:39.70, 1:59.77, 3:38.78 and 6:39.27 in the four statements.
Passages 02–06, 12 and 22 align TV and Signal.

[07](bby-a1-listen.html#signal-7) plays all of II. The bass begins with open
fifths and octaves under the tenor. Listen for the descent C–B♭–A♭–G under
the long C before the first march. [21](bby-a1-listen.html#signal-21) isolates
the return to the high register in II. In bar 77 the left hand holds E♭ across
beat three and joins the upper C at 2:20.95. The pedal clears before D–B♭.

[15](bby-a1-listen.html#signal-15) follows the development.
[16](bby-a1-listen.html#signal-16) plays the whole piece.
[18](bby-a1-listen.html#signal-18) shows which hand plays the tune in III.
In [20](bby-a1-listen.html#signal-20), switch between *BBY_A MP3* and *Signal*
at the same beat. The two scores are 179.343 seconds apart during this return.
IV fits the [last two instrumental lines](../build/yamato-ear/melodies/phrases.html#p12)
to A1’s fifty bars. Both Fs sound before A♭–G, giving the lead one extra attack.
