# BBY A1 X1 — Marcia ibrida, hybrid v5

A solo-piano march with fuller melody chords and metal-inspired syncopation in
later repetitions. The editable pitch/rhythm/tempo authority is
[bby_a1_x1.ly](bby_a1_x1.ly); its [performance sidecar](bby_a1_x1.performance.json)
supplies touch and voice mapping. The five named layers all represent one piano.

## Current changes

**Interwoven late march, bars 158–165.** The composer intended the repeated C
and E♭–G continuation to merge with the accompaniment. Inner figures now sit
closer to the melody and enter between its attacks. Together they form a steady
eighth-note line; two sixteenths at the end of bar 165 prepare the coming run.
Selected high answers fold into the shared register. X1 keeps selective chordal weight
and a firm quarter-note bass pulse.

**A supported scale handoff.** At bar 166, the scale begins in that shared
register over G2–D3–G3 bass motion. The left hand receives the final four scale
notes on beat 4 while G3 continues below them; the right hand holds G5. Bar 167
keeps the original turn over G2–D3–B2, leading into the next C. Bass keys are
held for 174 of 192 ticks in bar 166, instead of only 18 ticks. No pedal or
release changes are used to conceal a gap.

This revision changes only bars **158–167**. All main melody notes and touch,
the entire tempo map and all other note events remain unchanged.
See [the voicing and hand-assignment record](../../bkp/records/bby_a1_x1/interwoven-return-changes.json).

**Continuous support through long notes.** The previous sustained chords died
away too far during several transitions. Moving inner notes now carry the
cadences before the tenor statement, interlude, later returns and coda.
The D–B♭–C tails retain their connected F♯–F–E♭ guide tones, with stronger
harmony and quarter-note broken-chord support. The lower opening has firmer
bass and small responses under long notes. Delayed offbeat chords remain
selective; the arrangement does not return to the same reply in every bar.

**Lower second-repeat melody.** At the composer's explicit choice, the higher
melody from approximately **2:03–2:41 (bars 84–110)** moves down one octave:
60 main notes change register, with their rhythms and durations preserved.
Supporting harmony moves and softens around it; redundant upper octave doubling
gives way. The hands may exchange melodic responsibility. The earlier low
opening at 1:34 is not transposed again. The requested E-flat remains prominent.

**Original runs and a smoother scale entrance.** Bars 139–144 and the complete
rising handoff at 157 retain A1's notes and durations. The descent at 166 now
adapts its first six pitches into an upper arch; the final eight pitches/onsets
and the turn at 167 remain from A1. Bass support continues throughout the handoff.

**Slower lyrical recollection.** The short G–G–C recurrence at bars 125–138,
starting near **3:10**, now stays at **112–118 BPM**, like Scarlet Scarf.
Bars 139–144 gradually gather speed from 128 to 152 BPM. The third return
retains its previously requested 152 BPM and the next march its 156 BPM;
the longer recollection moves their start times to about 3:49 and 4:10.

The accepted-X prelude flow, expressive E-flat arrivals, clear Scarlet Scarf
melody and broad, human bass articulation from v3 remain. The prelude, Scarlet
Scarf and coda retain every note event and touch value. All 439 main melody
onsets/durations survive; the only pitch changes are the 60 requested octave drops.

## Form and character

| Approximate start | Bars | Character |
| --- | --- | --- |
| 0:00 | 1–15 | Familiar X prelude and flowing lower accompaniment |
| 0:30 | 16–27 | First call, supported connected transition |
| 0:46 | 28–48 | Firm march and singing chorus |
| 1:15 | 49–62 | Broad answer, continuing inner line through cadence |
| 1:34 | 63–74 | Projected tenor and stronger D–B♭–C support |
| 1:51 | 75–83 | Broad syncopated riff |
| 2:03 | 84–95 | Lowered chorus melody, expressive E-flat |
| 2:20 | 96–110 | Lowered second crest, then gradual relaxation |
| 2:41 | 111–124 | Scarlet Scarf above restrained chords |
| 3:10 | 125–138 | Slow lyrical recollection |
| 3:39 | 139–144 | Original runs gather speed |
| 3:49 | 145–157 | Broad return and original rising handoff |
| 4:10 | 158–167 | Full melodic chords and original scalar transition |
| 4:26 | 168–179 | Reinforced tenor beneath treble movement |
| 4:44 | 180–193 | Final riff, then graded cadence |
| 5:05 | 194–202 | Receding coda |

Scarlet Scarf (真赤なスカーフ / Makka na Scarf) was identified by the composer.
The key is C minor, retaining the source's chromatic D-major cadences.
Times follow score tempo; native block scheduling can differ slightly.

## Sound and verification

There are **2,860 notes**. **2,834 (99.09%)** use the approved mp–mf recorded
colours. Fourteen modest crest attacks and twelve fading-coda notes remain the
only exceptions. This preference is specific to LMMS 1.2.2, the BBY SFZ adapter,
patched sfizz 1.2.3 and Piano in 162's Purgatory Creek Korg edition.

All **856 used pitch/velocity pairs** trigger the intended main sample with
finite, nonzero output in actual sfizz probes with resonance removed. All 127
velocity-boundary checks pass. The continuous blends, register-dependent
releases and −24 dB sampled resonance are unchanged. No added reverb, EQ,
distortion, compression, limiting or sustain presses are used; mastering is
constant gain.

[score-comparison.json](../../bkp/records/bby_a1_x1/score-comparison.json) verifies that all 439 main
melody events and touch, all notes outside bars 158–167 and the complete tempo
map are unchanged from hybrid v4. Exact compiled events match the sidecar;
there are no same-key overlaps or duplicate simultaneous keys. All simultaneous
attacks pass the two-hand screen. Explicit held-key assignments in the edited
passage have maximum spans of ten semitones left and twelve right, with at most
two left-hand and four right-hand keys held. Full fingering and audition remain
separate from this reach check.

[interwoven-return-measurements.json](../../bkp/records/bby_a1_x1/interwoven-return-measurements.json)
compares the new render's transition and bass-register energy. Earlier broad
transition improvements are documented in [the v4 checkpoint](../../bkp/bby_a1_x1/hybrid-v4/README.md).
Hybrid v5 awaits composer audition.

The second half of bar 166 has **5.72 dB more bass-register energy** in
the comparison below 240 Hz after matching the unchanged reference passage.
That band includes partials from other notes; it is not an isolated hand stem.
The delivered audio has no measurement filter applied.

## Delivery and editing

The linked reports describe this edition. Rerendering writes a fresh
`.render.json` beside the new audio under `build/audio/`. The archived reports
stay fixed.

```sh
uv run python compose/bby_a1_x1/render.py
```

- `build/audio/bby_a1_x1-hybrid-v5.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x1-hybrid-v5.wav` — stereo, 48 kHz, 24-bit.
- `build/release/bby-a1-x-v8-x1-v5/bby_a1_x1-v4-v5-interwoven-comparison.mp3` — previous/current excerpt pairs.
- [delivery.json](../../bkp/records/bby_a1_x1/delivery.json) — measured delivery and comparison chapters.
- [render-report.json](../../bkp/records/bby_a1_x1/render-report.json) — score, sampler and engine evidence.
- [interwoven-return-changes.json](../../bkp/records/bby_a1_x1/interwoven-return-changes.json) — current edits.
- [hybrid-v4 checkpoint](../../bkp/bby_a1_x1/hybrid-v4/README.md).
- [hybrid-v3 checkpoint](../../bkp/bby_a1_x1/hybrid-v3/README.md).
- [hybrid-v2 checkpoint](../../bkp/bby_a1_x1/hybrid-v2/README.md).

The [archive](../../bkp/README.md) lists earlier editions. Private samples and generated
renders stay outside Git. Scores and performance data are the editable sources.


Current delivery: **5:31.62**, -16.6 LUFS integrated,
-1.0 dBFS true peak measured from the MP3. All 2,860 native note-on/off
pairs match and every track finishes with zero active voices.
