> Historical checkpoint at commit `b5ce523ccd0b93d441111e1f1adef88d601a3b94`.

# BBY A1 X1 — Marcia ibrida, hybrid v4

A solo-piano march with fuller melody chords and metal-inspired syncopation in
later repetitions. The editable pitch/rhythm/tempo authority is
[bby_a1_x1.ly](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/bby_a1_x1.ly); its [performance sidecar](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/bby_a1_x1.performance.json)
supplies touch and voice mapping. The five named layers all represent one piano.

## Current changes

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

**Original A1 runs restored.** Bar 157 regains the complete twelve-note rising
handoff, including its left-hand beginning. Bars 166–167 restore A1's fourteen-note
scalar figure and seven-note turn. The bass releases before the low run notes
so the left hand can help while the upper melody sustains. The existing 64 runs
at bars 139–144 regain their original note lengths. Pitches, onsets and durations
are checked against A1, rather than replacing these figures with a generic scale.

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

There are **2,912 notes**. **2,886 (99.11%)** use the approved mp–mf recorded
colours. Fourteen modest crest attacks and twelve fading-coda notes remain the
only exceptions. This preference is specific to LMMS 1.2.2, the BBY SFZ adapter,
patched sfizz 1.2.3 and Piano in 162's Purgatory Creek Korg edition.

All **853 used pitch/velocity pairs** trigger the intended main sample with
finite, nonzero output in actual sfizz probes with resonance removed. All 127
velocity-boundary checks pass. The continuous blends, register-dependent
releases and −24 dB sampled resonance are unchanged. No added reverb, EQ,
distortion, compression, limiting or sustain presses are used; mastering is
constant gain.

[score-comparison.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/score-comparison.json) verifies the octave scope,
restored source runs, retained melody rhythm, unchanged sections and exact
compiled events. There are no same-key overlaps or duplicate simultaneous keys.
All simultaneous attacks fit two groups of at most five notes within an octave;
this is a reach screen, not a complete fingering proof.
[continuity-measurements.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/continuity-measurements.json) measures the
render: the worst late-half-bar drop in the targeted transitions falls from
**17.03 to 5.10 dB**. An unchanged reference passage removes constant mastering
gain from the comparison. Musical contrast remains; no loudness flattening is
applied. Hybrid v4 awaits composer audition.

## Delivery and editing

```sh
uv run python compose/bby_a1_x1/render.py
```

- `build/audio/bby_a1_x1-hybrid-v4.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x1-hybrid-v4.wav` — stereo, 48 kHz, 24-bit.
- `build/audio/bby_a1_x1-v3-v4-continuity-comparison.mp3` — previous/current excerpt pairs.
- [delivery.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/delivery.json) — measured delivery and comparison chapters.
- [render-report.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/render-report.json) — score, sampler and engine evidence.
- [continuity-and-runs-changes.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/continuity-and-runs-changes.json) — actual edits.
- [hybrid-v3 checkpoint](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/history/hybrid-v3/README.md).
- [hybrid-v2 checkpoint](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x1/history/hybrid-v2/README.md).

Original A1 and earlier audio remain available. Private samples and generated
renders stay outside Git. Scores and performance data are the editable sources.

Current delivery: **5:31.62**, -16.6 LUFS integrated,
-1.0 dBFS true peak measured from the MP3. All 2,912 native note-on/off
pairs match and every track finishes with zero active voices.
