> Historical checkpoint at commit `b5ce523ccd0b93d441111e1f1adef88d601a3b94`.

# BBY A1 X — continuous v7

An intimate solo-piano variation of [A1](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/../bby_a1/README.md), in C minor.
The editable pitch/rhythm/tempo authority is [bby_a1_x.ly](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/bby_a1_x.ly); the
[performance sidecar](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/bby_a1_x.performance.json) supplies touch and voice mapping.
Original A1 and accepted X continuous v5 remain available as checkpoints.

## Current changes

The composer reported abrupt loss of accompaniment through the long transition
notes, particularly before the tenor statement and in the D–B♭–C tails.
Continuous v7 gives those passages a continuing inner line and stronger support,
so the sound does not depend on one decaying attack. The three D–B♭–C tails
retain their connected F♯–F–E♭ guide tones, now over a flowing quarter-note
figure. Other active cadences taper gradually into the next section. This
retains the earlier request to use delayed bass-then-chord replies selectively.

Selected **original A1 runs return**. Bar 157 restores the full twelve-note
ascent across the two hands; bars 166–167 restore the source's fourteen-note
scalar figure and seven-note turn. The existing 64 running notes at bars
139–144 recover their original 24/12-tick articulation and a clearer touch.
Source pitches, onsets and durations are checked against A1. The bass releases
before the left hand takes the lower run notes at bar 166.

The short **G–G–C recollection at bars 125–138 slows to 112–118 BPM**, matching
Scarlet Scarf's lyrical pace. The running transition then gathers speed from
132 to 164 BPM into the existing third return. No other section's tempo changes.

All 439 main melody pitches, onsets, durations and touch remain unchanged.
The complete prelude, Scarlet Scarf and coda note events and touch are preserved.
There are **1,795 notes**, with 1,769 (**98.55%**) in the approved mp–mf range;
the same fourteen crest and twelve fading-coda excursions remain.

## Form

| Approximate start | Bars | Character |
| --- | --- | --- |
| 0:00 | 1–15 | Restrained lyrical prelude |
| 0:33 | 16–27 | First call and connected transition |
| 0:52 | 28–62 | Light march, flowing chorus, broad answer |
| 1:43 | 63–74 | Lower tenor statement, supported transition |
| 2:02 | 75–110 | Second march and chorus, gradual relaxation |
| 2:56 | 111–124 | Scarlet Scarf, tender and reflective |
| 3:25 | 125–138 | Slow recollection at interlude pace |
| 3:54 | 139–144 | Original running figures gather momentum |
| 4:04 | 145–157 | Developed return and original rising handoff |
| 4:23 | 158–167 | Upper-voice march, original descending run |
| 4:38 | 168–179 | Tenor melody beneath treble motion |
| 4:57 | 180–193 | Final statement, supported gradual cadence |
| 5:19 | 194–202 | Quiet farewell |

The interlude is **真赤なスカーフ / Makka na Scarf**, identified by the composer.
The source's distinctive D-major cadences remain within the C-minor setting.
Times are score-derived; native block scheduling can differ slightly.

## Sound and verification

The response remains specific to **LMMS 1.2.2 + BBY SFZ adapter + patched sfizz
1.2.3, using Piano in 162's Purgatory Creek Korg edition**. Continuous waveform
blends use the approved attack-level matching. Most notes use mp–mf; other
recorded colours are reserved for the existing crest and coda exceptions.
This creates intermediate samples, not physically synthesized hammer strikes.

The v5 half-step velocity-boundary fix remains. All **763 used pitch/velocity
pairs** produce exactly one intended main sample with finite, nonzero output
in actual sfizz probes with resonance removed. All 127 boundary checks pass.
Register-dependent main releases and −24 dB sampled resonance are unchanged.
There is no sustain-controller use, added reverb, EQ, compression or limiting;
mastering applies constant gain.

[score-comparison.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/score-comparison.json) verifies source runs, melody,
unchanged sections, note/velocity conversion and absence of same-key overlaps.
Three inherited simultaneous spreads exceed the conservative octave-per-hand
screen; this revision adds none. Full fingering/engraving remains deferred.
[continuity-measurements.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/continuity-measurements.json) measures the
actual render: the worst late-half-bar level drop in the targeted cadences
falls from **14.17 to 4.98 dB**. Comparisons remove constant mastering-gain
differences using an unchanged reference passage. They do not flatten dynamics
or establish listening approval; v7 awaits composer audition.

## Delivery and editing

```sh
uv run python compose/bby_a1_x/render.py
```

- `build/audio/bby_a1_x-continuous-v7.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x-continuous-v7.wav` — stereo, 48 kHz, 24-bit.
- `build/audio/bby_a1-x-v6-v7-continuity-comparison.mp3` — previous/current excerpt pairs.
- [delivery.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/delivery.json) — delivery measurements and comparison chapters.
- [render-report.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/render-report.json) — engine and sample-trigger evidence.
- [continuity-and-runs-changes.json](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/continuity-and-runs-changes.json) — actual edits.
- [continuous-v6 checkpoint](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/history/continuous-v6/README.md).
- [accepted continuous-v5 checkpoint](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/history/continuous-v5/README.md).

Edit the LilyPond score, update matching sidecar identities and touch, and rerender.
The arrangement-specific instrument is rebuilt for the exact used sample pairs.
Private recordings and rendered audio stay outside Git.
See the [engine-specific attack preference](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/../../notes/piano-attack-preferences.md)
and the [historical accepted-X structure report](https://github.com/harryzhou2000/bby-compose/blob/b5ce523ccd0b93d441111e1f1adef88d601a3b94/compose/bby_a1_x/../../notes/bby-a1-x-structure-and-style.md).

Current delivery: **5:45.83**, -15.9 LUFS integrated,
-1.0 dBFS true peak measured from the MP3. All 1,795 native note-on/off
pairs match and every track finishes with zero active voices.
