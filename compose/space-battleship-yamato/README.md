# Space Battleship Yamato (宇宙戦艦ヤマト) Reference Score

The reference recording is the approximately 90-second *STAR BLAZERS 2199* opening: **STAR BLAZERS 2199 | Opening | Uchuu Senkan Yamato - ISAO SASAKI | aniverse** ([YouTube TWpam4WgB9w](https://www.youtube.com/watch?v=TWpam4WgB9w)).

## Current concert score

[Opening score](opening.ly) · [PDF](../../build/yamato-ear/opening.pdf) · [MP3](../../build/yamato-ear/opening.mp3)

This concert edition supplies [Signal and Answer](../bby_a1_signal/) with
the TV tempo map and vocal rhythm. The lead uses the [instrumental readings](melodies/#phrase-by-phrase)
for the short G in bars 21 and 35, the ascents in 22, 29 and 36, and the
passing E♭ in the title call in 38. The TV singer can be heard separately
in the [listening comparison](../../notes/bby-a1-listen.html#signal-6).

In bars 7–8 the trumpet plays G–C–D four times, then D–F–G four times.
The [stereo recording](https://www.bilibili.com/video/BV1HHkQzMEwf/?t=11)
makes the third G and the early fourth D especially clear just before 0:15.
The two bars begin at about 0:11.30 and 0:13.06 there. This score keeps
the [TV opening](https://www.youtube.com/watch?v=TWpam4WgB9w&t=12s) timing
of 0:11.985 and 0:13.845, with the sustained G at 0:15.725.

## Earlier draft score

The score is edited in LilyPond at [reference.ly](reference.ly). It has been edited from the initial neural-model transcription into four parts.
Its fidelity to the recording remains unverified; compilation and pitch-tracker
agreement do not establish a reference-accurate transcription. The following
outline describes the draft:

1. **Vocals:**
   - Intro female scat chorus (*"Ah..."*) in bars 5–8 over the descending minor progression.
   - Lead baritone vocal (Isao Sasaki) starting at bar 11 (*"Saraba Chikyuu yo..."*), through Verse 2 (*"Uchuu no kanata..."*), Bridge (*"Kanarazu koko e..."*), and Climax (*"Uchuu senkan YAMATO"*).
   - Complete syllable lyrics aligned to the melody.
2. **Brass & Lead:**
   - Iconic opening horn fanfare in bars 1–4.
   - Call-and-response brass countermelodies and fills in the verses (bars 17–18, 25–26).
   - Climax brass declamation and heroic outro fanfare (bars 35–48).
3. **Accompaniment / Strings:**
   - Rhythmic marching harmony in C minor ($i \to iv \to i \to \text{III} \to \text{VI} \to V$).
   - Lyrical major lift in the Bridge (E-flat major / A-flat major).
4. **Bass:**
   - Classic marching alternating root-fifth bassline and chromatic transitions.

The raw machine output from the initial Basic Pitch run is preserved in [reference.ly.raw-draft](reference.ly.raw-draft).

## Compilation and Outputs

Compile the score with GNU LilyPond:

```sh
.tools/lilypond-2.26.0/bin/lilypond \
  -o build/yamato-reference/reference \
  compose/space-battleship-yamato/reference.ly
```

Outputs generated in `build/yamato-reference/`:
- `reference.pdf`: Full engraved conductor/performance score.
- `reference.midi`: Multi-track standard MIDI file.

Synthesize audio preview with FluidSynth:

```sh
.tools/usr-root/usr/bin/fluidsynth -ni -a file \
  -F build/yamato-reference/draft-float.wav -T wav -O float -r 44100 \
  -g 0.5 -R 0 -C 0 /usr/share/sounds/sf2/TimGM6mb.sf2 \
  build/yamato-reference/reference.midi
ffmpeg -y -i build/yamato-reference/draft-float.wav -c:a libmp3lame -b:a 192k build/audio/yamato-reference-draft.mp3
```
