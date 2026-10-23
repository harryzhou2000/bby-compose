# Intermediate mp–mf attack auditions

**Status: auditioned and approved for use, 2026-10-23.**
The composer approved intermediate attacks, with mp–mf used for most notes
and excursions outside that range only where musically necessary. This guide
describes the original comparison experiment; A1 X continuous v4 uses a
full-length derived bank, not these eight-second audition files.
This experiment concerns the exact engine/recording combination in
[piano-attack-preferences.md](piano-attack-preferences.md).

## Listen

Each comparison runs in the same order:

| Case | Main attack waveform |
| --- | --- |
| A | Original mp take, level-matched control |
| B | 75% mp + 25% mf |
| C | 50% mp + 50% mf |
| D | 25% mp + 75% mf |
| E | Original mf take, level-matched control |

Percentages are **linear waveform amplitude weights before final level
matching**. They are not MIDI velocity values or claims about a pianist's
physical strike force. The endpoints have also been gain-adjusted for fair
comparison; they are not unmodified-volume sample-bank previews.

- [Single-note ladder, MP3](../build/attack-auditions/mp-mf-intermediates/01-single-note-ladder.mp3)
  — C3, C4 (middle C), G4, C5. Each pitch is played A–E before moving to the next.
  Pitch groups start at 0:00, 0:15, 0:30, 0:45; cases are three seconds apart.
- [Chords and repeated attacks, MP3](../build/attack-auditions/mp-mf-intermediates/02-chord-and-repetition-ladder.mp3)
  — each case contains a C-minor chord and repeated C-minor triads.
  A–E start at 0:00, 0:07.5, 0:15, 0:22.5, 0:30.
- [A1 X lyrical phrase, MP3](../build/attack-auditions/mp-mf-intermediates/03-a1x-lyrical-phrase.mp3)
  — bars 111–116 with the score's original touch and local tempo.
  A–E start at 0:00, 0:16.5, 0:33, 0:49.5, 1:06.
- [Derived B/C/D WAV sample banks, ZIP](../build/attack-auditions/mp-mf-intermediates/intermediate-samples.zip)
  — 42 audition samples across the 14 pitches needed by the tests.

Lossless 48 kHz/24-bit WAV versions sit beside every MP3. Individual musical
phrase files are named `phrase-A-mp`, `phrase-B-mp75-mf25`,
`phrase-C-mp50-mf50`, `phrase-D-mp25-mf75`, and `phrase-E-mf` in the same folder.

Listen for the hammer's definition, how naturally it connects to the body of
the note, and whether the blends introduce beating, hollowness, or a doubled
attack. The chord/repetition test is particularly useful for detecting a
texture that seems acceptable on one sustained note but becomes rough in use.
A preference can be stated by case letter, and may differ by register or
between melody and accompaniment. The composer approved the blending approach without choosing one fixed
A–E mixture for every note.

## How the samples were made

The input is the existing close, pedal-up **mezzopiano** and **mezzoforte**
recordings from the Purgatory Creek Korg edition of Piano in 162. Each source
starts at its stored sample offset. Both endpoint waveforms are first matched
by stereo RMS over their first 250 ms. B/C/D are linear sums of these matched
waveforms; each resulting attack is then matched over the same window. A
shared headroom adjustment for all five versions of a pitch prevents clipping.

No phase alignment, spectral morphing, EQ, compression, or physical hammer
model is used. These are derived blends of two recorded strikes. Phase
interaction remains possible and is part of what the audition is meant to
evaluate. Smooth blend weights do not guarantee a perceptually smooth or
convincing intermediate attack.

Each derived sample is an **eight-second, 44.1 kHz, 24-bit stereo WAV**, with a
100 ms fade at its end. The audition bank covers MIDI keys
41, 44, 48, 55, 56, 60, 62, 63, 65, 67, 68, 70, 72, 75.
It contains 70 files including the two controls, of which 42 are B/C/D
intermediates. This is a limited audition bank, not a full-range production
instrument. The adoption decision has now been given. The new X builder produces
full-length samples covering its compiled score, followed by render checks.

## Playback controls

All five cases run through the installed **LMMS 1.2.2 + BBY SFZ adapter + patched
sfizz 1.2.3**, with the same render quality as the current piano production
path. The main release is 650 ms and `amp_veltrack=50` remains active.
Each case uses its chosen attack waveform at every velocity; this experiment
does not introduce new velocity thresholds.

Single notes and chords are **dry**, to expose the attacks. The musical phrase
adds the **same fixed mf pedal-down resonance recording in all cases**, at
−18 dB, skipping its first 300 ms, with 80 ms fade-in and 1.2 s release.
Holding this resonance layer constant isolates the main attack choice; it is
a test control, not a proposed change to the production resonance mapping.

Comparable clips are then matched to equal stereo RMS with constant gain and
shared peak headroom. No compressor or limiter is applied. Equal RMS is a
repeatable comparison control, not a guarantee of identical perceived loudness.

## Verification and reproducibility

Run from the repository root:

```sh
uv run python scripts/make_intermediate_attack_auditions.py
```

The script verifies original sample checksums, finite output, actual native
note-on/off counts, zero remaining voices, absence of unsupported SFZ opcodes,
and a silent final raw tail. It also verifies that the current score, touch,
production scripts, accepted A1 instrument, and clarity-v2 MP3 remain unchanged.

Each native render contains 20 dry-probe notes and 43 musical-phrase notes.
The [compact manifest](intermediate-attack-auditions.json) records the engines,
protected-file hashes, output hashes, and listening order. Full sample-level
provenance and render logs are under
`build/attack-auditions/mp-mf-intermediates/`.

These checks establish file/render integrity. The subsequent composer
audition approved the intermediate-attack approach; whole-render acceptance
is a separate listening judgment.
