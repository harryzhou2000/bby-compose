# BBY A1 X — continuous v8

An intimate solo-piano variation of [A1](../bby_a1/README.md), in C minor.
The editable pitch/rhythm/tempo authority is [bby_a1_x.ly](bby_a1_x.ly); the
[performance sidecar](bby_a1_x.performance.json) supplies touch and voice mapping.
Original A1 and accepted X continuous v5 remain available as checkpoints.

## Current changes

**Interwoven late march, bars 158–165.** The composer intended the repeated C
and E♭–G continuation to merge with the accompaniment. Inner figures now sit
closer to the melody and enter between its attacks. Together they form a steady
eighth-note line; two sixteenths at the end of bar 165 prepare the coming run.
Selected high answers fold into the shared register. X keeps light two-beat bass support.

**A supported scale handoff.** At bar 166, the scale begins in that shared
register over G2–D3–G3 bass motion. The left hand receives the final four scale
notes on beat 4 while G3 continues below them; the right hand holds G5. Bar 167
keeps the original turn over G2–D3–B2, leading into the next C. Bass keys are
held for 174 of 192 ticks in bar 166, instead of only 18 ticks. No pedal or
release changes are used to conceal a gap.

This revision changes only bars **158–167**. All main melody notes and touch,
the entire tempo map and all other note events remain unchanged.
See [the voicing and hand-assignment record](../../bkp/records/bby_a1_x/interwoven-return-changes.json).

The composer reported abrupt loss of accompaniment through the long transition
notes, particularly before the tenor statement and in the D–B♭–C tails.
Continuous v8 gives those passages a continuing inner line and stronger support,
so the sound does not depend on one decaying attack. The three D–B♭–C tails
retain their connected F♯–F–E♭ guide tones, now over a flowing quarter-note
figure. Other active cadences taper gradually into the next section. This
retains the earlier request to use delayed bass-then-chord replies selectively.

The original A1 runs at bars 139–144 and the full twelve-note rising handoff
at bar 157 remain. The descent at 166 is now an adaptation: its first six
pitches make a connected upper arch, and the original final eight pitches/onsets
lead into the unchanged turn at bar 167. This responds to the composer's request
to smooth the entrance while retaining the character of their running passage.

The short **G–G–C recollection at bars 125–138 slows to 112–118 BPM**, matching
Scarlet Scarf's lyrical pace. The running transition then gathers speed from
132 to 164 BPM into the existing third return. No other section's tempo changes.

All 439 main melody pitches, onsets, durations and touch remain unchanged.
The complete prelude, Scarlet Scarf and coda note events and touch are preserved.
There are **1,794 notes**, with 1,768 (**98.55%**) in the approved mp–mf range;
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

The v5 half-step velocity-boundary fix remains. All **771 used pitch/velocity
pairs** produce exactly one intended main sample with finite, nonzero output
in actual sfizz probes with resonance removed. All 127 boundary checks pass.
Register-dependent main releases and −24 dB sampled resonance are unchanged.
There is no sustain-controller use, added reverb, EQ, compression or limiting;
mastering applies constant gain.

[score-comparison.json](../../bkp/records/bby_a1_x/score-comparison.json) verifies the 439-note main line,
all notes outside bars 158–167, exact compiled note/velocity events, the unchanged
tempo map, and the interwoven eighth-note sequence. There are no duplicate keys
or same-key overlaps. In the edited passage, explicit hand assignments include
held notes: maximum span is ten semitones left and twelve right, with at most
two keys held by either hand. This is a reach screen, not a full fingering review.
Three inherited attack-spread exceptions elsewhere in X remain unchanged.

[interwoven-return-measurements.json](../../bkp/records/bby_a1_x/interwoven-return-measurements.json)
compares the rendered passage and bass-register energy; the measurements do not
substitute for listening approval. The earlier wider transition measurements
are retained in [the v7 checkpoint](../../bkp/bby_a1_x/continuous-v7/README.md).

The second half of bar 166 has **4.75 dB more bass-register energy** in
the comparison below 240 Hz after matching the unchanged reference passage.
That band includes partials from other notes; it is not an isolated hand stem.
The delivered audio has no measurement filter applied.

## Delivery and editing

The linked reports describe this edition. Rerendering writes a fresh
`.render.json` beside the new audio under `build/audio/`. The archived reports
stay fixed.

```sh
uv run python compose/bby_a1_x/render.py
```

- `build/audio/bby_a1_x-continuous-v8.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x-continuous-v8.wav` — stereo, 48 kHz, 24-bit.
- `build/release/bby-a1-x-v8-x1-v5/bby_a1_x-v7-v8-interwoven-comparison.mp3` — previous/current excerpt pairs.
- [delivery.json](../../bkp/records/bby_a1_x/delivery.json) — delivery measurements and comparison chapters.
- [render-report.json](../../bkp/records/bby_a1_x/render-report.json) — engine and sample-trigger evidence.
- [interwoven-return-changes.json](../../bkp/records/bby_a1_x/interwoven-return-changes.json) — current edits.
- [continuous-v7 checkpoint](../../bkp/bby_a1_x/continuous-v7/README.md).
- [continuous-v6 checkpoint](../../bkp/bby_a1_x/continuous-v6/README.md).
- [accepted continuous-v5 checkpoint](../../bkp/bby_a1_x/continuous-v5/README.md).

Edit the LilyPond score, update matching sidecar identities and touch, and rerender.
The arrangement-specific instrument is rebuilt for the exact used sample pairs.
Private recordings and rendered audio stay outside Git.
See the [engine-specific attack preference](../../notes/piano-attack-preferences.md)
and the [historical accepted-X structure report](../../notes/bby-a1-x-structure-and-style.md).


Current delivery: **5:45.83**, -15.9 LUFS integrated,
-1.0 dBFS true peak measured from the MP3. All 1,794 native note-on/off
pairs match and every track finishes with zero active voices.
