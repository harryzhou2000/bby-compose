> Historical checkpoint at commit `4d58e36d839c1d147e56a126a1f14b8db460fd62`.

# BBY A1 X1 — Marcia ibrida, hybrid v3

Solo piano combining the original march with fuller melody chords and
metal-inspired syncopation in later repetitions. Hybrid v3 restores the
accepted X prelude's flow, emphasizes E-flat and Scarlet Scarf, broadens the
bass articulation, and connects the D–B♭–C transition tails.

The editable pitch/rhythm/tempo authority is [bby_a1_x1.ly](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/bby_a1_x1.ly).
Its [performance sidecar](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/bby_a1_x1.performance.json) supplies touch and voice
mapping. The five named layers all represent one piano.

## Musical changes

- **Flowing prelude:** the accepted X melody and all 86 lower accompaniment
  attacks return. Upper decorations give way to the familiar line. Bass holds
  last 3.75 beats and broken chords connect, without adding pedal or resonance.
- **Expressive E-flat:** the G–C / E♭–D–B♭–C response projects E-flat at bars
  41, 88, 130, 131 and 172, then relaxes into D and B-flat. Supporting voices
  yield. The second-repeat arrival is near **2:09**, in the passage beginning
  around 2:05. The key is C minor; chromatic D-major cadences are retained.
- **Clear Scarlet Scarf:** all 32 main notes in bars 111–124 remain, played
  more strongly within mp–mf. Supporting chords recede. The attribution,
  真赤なスカーフ / Makka na Scarf, was supplied by the composer.
- **Broader bass:** later riffs keep syncopated eighth-note accents and open
  fifths. Clipped sixteenth-note bass bursts become six- or eight-attack figures;
  their shortest key holds increase from 9 to 21 ticks. Ordinary bass beats
  and chord responses also have more body and softer accents. The fuller
  melodic hand retains 793 supporting chord/octave notes.
- **Connected transitions:** bars 25–27, 72–74 and 154–156 share X v6's
  F♯–F–E♭ guide line beneath D–B♭–C. Harmony arrives with the melody and
  sustains; bass broadens into half notes. These tails start near **0:42, 1:47
  and 3:53** in X1. The original four-note pickup after the last tail remains.
  Many repeated offbeat chord answers give way to the melodic chords already
  present. The march pulse continues between transitions.

All **439 main melody pitches, onsets and durations** remain intact. The
hybrid-v2 tempo map is retained, including **152 BPM at bar 145** and
**156 BPM at bar 158**. The short melodic runs and the coda remain.

## Form and intended character

| Start | Bars | Character |
| --- | --- | --- |
| 0:00 | 1–15 | Familiar X prelude, flowing lower accompaniment |
| 0:30 | 16–27 | Clear first call, connected transition |
| 0:46 | 28–48 | Firm march, then singing chorus |
| 1:15 | 49–62 | Broad first crest and breathing cadence |
| 1:34 | 63–74 | Projected tenor, connected transition |
| 1:51 | 75–83 | Broad syncopated piano riff |
| 2:03 | 84–95 | Chordal chorus with expressive E-flat arrivals |
| 2:20 | 96–110 | 3+3+2 accents, then relaxation |
| 2:41 | 111–124 | Scarlet Scarf above restrained chords |
| 3:10 | 125–144 | Recollection and light melodic runs |
| 3:39 | 145–157 | Slower heavy return, connected transition |
| 4:00 | 158–167 | Full melodic chords and measured tread |
| 4:15 | 168–179 | Reinforced tenor beneath treble movement |
| 4:33 | 180–193 | Final riff and broad melodic crest |
| 4:55 | 194–202 | Receding coda |

Times follow score tempo and may differ slightly from native block scheduling.

## Sound and verification

There are **2,830 notes**. **2,804 (99.08%)** stay within the approved mp–mf
recorded colours. Fourteen modest crest attacks and twelve fading-coda notes
remain the only excursions. This response is specific to LMMS 1.2.2, the BBY
SFZ adapter, patched sfizz 1.2.3 and Piano in 162's Purgatory Creek Korg edition.

All **797 used pitch/velocity combinations** pass actual sampler checks with
resonance removed: exactly one intended main sample, finite nonzero output,
and correct sample selection. All 127 velocity-boundary checks pass. The
register-dependent releases, −24 dB sampled resonance and continuous blend
response remain unchanged. There is no added reverb, EQ, distortion,
compressor, limiter or sustain-controller use; mastering applies constant gain.

[score-comparison.json](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/score-comparison.json) checks melody, transitions,
prelude, E-flat accents, exact compiled events and absence of same-key overlaps.
All simultaneous attacks fit two groups of at most five notes within an octave.
This is an attack-reach screen, not a complete fingering or sustained-hand proof.
[hybrid-v3-changes.json](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/hybrid-v3-changes.json) records the prelude/touch/bass
revision; [transition-texture-changes.json](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/transition-texture-changes.json)
records the subsequent shared transition edits. The final authoritative counts
and notes are in the current score, sidecar and comparison report.

These technical checks do not establish listening approval. Hybrid v3 awaits
composer audition.

## Render and delivery

```sh
uv run python compose/bby_a1_x1/render.py
```

- `build/audio/bby_a1_x1-hybrid-v3.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x1-hybrid-v3.wav` — stereo, 48 kHz, 24-bit.
- [delivery.json](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/delivery.json) — measured properties and comparison chapters.
- [render-report.json](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/render-report.json) — score, sampler and engine evidence.
- `build/audio/bby_a1_x1-v2-v3-phrasing-comparison.mp3` — v2 then v3 excerpts.
- `build/audio/bby_a1-x-and-x1-transition-comparison.mp3` — old/new transition pairs for X and X1.

The [hybrid-v2 checkpoint](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/history/hybrid-v2/README.md) and
[march-v1 checkpoint](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x1/history/march-v1/README.md) preserve prior deliveries.
Original A1 is unchanged. Accepted X v5 remains available; X v6 carries the
later transition edits. Private samples and generated audio remain outside Git.

Current delivery: **5:20.97**, -16.7 LUFS integrated,
-1.0 dBFS true peak measured from the MP3. All 2,830 native note-on/off
pairs match and every track finishes with zero active voices.
