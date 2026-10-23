> Historical checkpoint at commit `4d58e36d839c1d147e56a126a1f14b8db460fd62`.

# BBY A1 X

An intimate solo-piano variation of [`bby_a1`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/../bby_a1/README.md), in C minor.
The editable note/tempo authority is [`bby_a1_x.ly`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/bby_a1_x.ly); its sibling
[performance file](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/bby_a1_x.performance.json) supplies touch and part mapping.
The original A1 score, performance file, and BBY_A project remain unchanged.

## Composition

The 202-bar, 1,714-note form combines a newly written restrained prelude,
recurring Yamato calls and marches, a lyrical **Scarlet Scarf** interlude
(bars 111–124), developed returns, and a quiet nine-bar coda. The composer
identified the interlude as **真赤なスカーフ / Makka na Scarf**, by Hiroshi
Miyagawa. Its melody is inherited from A1; it is not newly composed for X.

The accompaniment is largely recomposed, with reduced octave reinforcement,
broken chords, open voicings, minor ninths and seventh colours. The tenor
variation and hand-exchange passage bring the lower melody forward. The
source's distinctive D-major-to-C-minor cadences remain. Four named parts are
layers within one piano, not four separate instruments.

The editorial aim is a clear contrast of resolve and tenderness. Akira
Miyagawa's [official Yamato 2202 interview](https://www.yamato2202.net/special/special1_2.html)
informed the approach to reinterpreting the original musical language. The
pitch source is the supplied A1 composition; this is not a transcription of a
separately auditioned recording.

See the [section-by-section structure and style report](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/../../notes/bby-a1-x-structure-and-style.md).

| Approximate time | Bars | Passage |
| --- | --- | --- |
| 0:00 | 1–15 | New prelude, dolce |
| 0:33 | 16–62 | First call, light march, flowing chorus |
| 1:43 | 63–110 | Tenor variation and broader response |
| 2:56 | 111–124 | Scarlet Scarf interlude |
| 3:25 | 125–144 | Recollection and transition |
| 3:56 | 145–167 | Developed return |
| 4:31 | 168–179 | Left-hand melody beneath treble filigree |
| 4:49 | 180–193 | Final statement |
| 5:12 | 194–202 | Quiet coda, morendo |

## Current revision: continuous v6

Continuous v6 responds to the composer's request for less repeated
bass-then-chord accompaniment and more connected transition tails. The long
D–B♭–C phrases at bars **25–27, 72–74 and 154–156** now share a sustained
**F♯–F–E♭ inner line**, with their chords entering alongside the melody.
The support holds for 3.75 beats and leads into the following section.
The three tails begin around **0:47, 1:57 and 4:09** in this edition.

The delayed half-beat inner entry remains in ten selected bars, down from 49.
Other phrases use simultaneous support or a restrained broken inner chord.
The accepted prelude, all 439 main melody notes and their touch, the complete
tempo map, the short melodic runs and the coda are preserved. The three
transition harmonies remain D major–B♭ major–C minor.
See [the texture edits](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/transition-texture-changes.json) and
[score verification](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/score-comparison.json). Continuous v5 remains available
as an [accepted checkpoint](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/history/continuous-v5/README.md).

The composer approved the intermediate-attack auditions, with **mp–mf as the
predominant range and excursions only where needed**. This preference applies
to the local LMMS 1.2.2 / BBY SFZ adapter / patched sfizz 1.2.3 and Piano in 162
**Purgatory Creek Korg edition**, with this project's response settings.

[`continuous_profile.py`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/continuous_profile.py) uses the auditioned
attack-level matching and waveform blending on full-length source takes.
Smooth weights interpolate at all available MIDI 1 note-on velocities; the
builder creates only the pitch/velocity pairs required by the compiled score.
It does not physically synthesize new hammer strikes or change timbre during
a held note. Original recordings and the accepted A1 instrument are preserved.

- **98.5% of notes use only mp–mf.** Fourteen final-crest attacks add a small
  amount of f (at most 17.3% waveform amplitude before normalization); twelve
  fading-coda accompaniment notes dip into p–mp.
- **Refined touch and phrasing.** Short pickups and decoration are lighter;
  the tenor remains prominent; the strongest touch is reserved for the final
  statement. The interlude settles more evenly around 116–118 BPM.
- **Less lingering overlap.** In response to the composer's cloudiness report,
  1,253 accompaniment holds are shorter. Melody holds, pitches and onsets are
  unchanged. Main release varies from 280 ms in the low register to 600 ms
  in the treble, instead of a uniform 650 ms.
- **Lighter sampled resonance.** A fixed mf pedal-down take remains underneath,
  now at −24 dB with 650 ms release, rather than −18 dB / 1.2 s. The 300 ms
  attack skip and 80 ms fade-in remain. No sustain-controller presses are used.

**V5 fixes missing main attacks in v4.** Numerical rounding at exact SFZ
velocity boundaries suppressed 98 main attacks, including 16 Cantabile notes
(four in the prelude). Another 136 notes selected the adjacent velocity's
sample. Resonance still played and the MIDI events were counted, so previous
event-total checks missed the defect. Half-step velocity boundaries now place
each integer velocity safely inside its intended zone. The score, touch,
articulation, source waveforms and resonance settings are identical to v4.
See the [diagnosis and verification](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/../../notes/bby-a1-x-missing-attacks.md).

No EQ, denoising, compressor, limiter, or added reverb is applied. Mastering is
constant peak gain. The original, clarity-v2 and continuous-v3 deliveries
remain available for comparison.

## Render and edit

From the repository root:

```sh
uv run python compose/bby_a1_x/render.py
```

- `build/audio/bby_a1_x-continuous-v6.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x-continuous-v6.wav` — stereo, 48 kHz, 24-bit.
- `build/bby_a1_x-continuous-v6/bby_a1_x.midi` — compiled score with touch.
- [`render-report.json`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/render-report.json) — current render validation.
- [`delivery.json`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/delivery.json) — loudness, file hashes and comparison chapters.
- `build/audio/bby_a1-x-and-x1-transition-comparison.mp3` — old/new transition pairs for X and X1.
- `build/audio/bby_a1_x-v4-v5-restored-notes-check.mp3` — prelude: v4 at 0:00,
  v5 at 0:14; Scarlet Scarf excerpt: v4 at 0:28, v5 at 0:39.
- [`missing-attacks-v5.json`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/missing-attacks-v5.json) — confirmed affected notes and regression evidence.
- `build/audio/bby_a1_x-v2-then-v4-prelude.mp3` — level-matched comparison: v2
  first, one-second pause, then v4 at 0:34.10.
- [`continuous-v3-changes.json`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/continuous-v3-changes.json) — touch/tempo edits.
- [`continuous-v4-articulation.json`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/continuous-v4-articulation.json) — shorter holds.

Edit notes and tempo in `.ly`, then update matching sidecar note identities
and touch; rerender to rebuild sample coverage. The renderer checks exact
note/channel/timing/velocity conversion, native engine event counts, supported
opcodes and completed decay. Before rendering, [`validate_profile.py`](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/validate_profile.py)
loads the pinned sfizz library and checks all 127 velocity boundaries, verifies
the exact sample zones, and renders each of the 718 used main attacks with
resonance removed. Every pair must produce exactly one voice with finite,
nonzero audio. This check rejects the old v4 mapping. Its arrangement-specific instrument does not
support sustain CC64. Tempo must fit integer BPM and the 48-tick quarter grid.
Conventional two-staff engraving is deferred.

Historical evidence: [v1](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/render-report-v1.json),
[clarity v2](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/render-report-clarity-v2.json),
[continuous v3](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/render-report-continuous-v3.json),
[continuous v4](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/render-report-continuous-v4.json), and
[clarity measurements](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/clarity-comparison.json). `clarity_profile.py` is retained
for the historical threshold-only experiment; the current renderer uses the
continuous builder. See [the scoped preference](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/../../notes/piano-attack-preferences.md)
and [original approved auditions](https://github.com/harryzhou2000/bby-compose/blob/4d58e36d839c1d147e56a126a1f14b8db460fd62/compose/bby_a1_x/../../notes/intermediate-attack-auditions.md).

On 2026-10-23 the composer accepted X as preserving most of the original
intentions and being a better version. The earlier intermediate-sample approval
and the v5 technical correction remain documented separately.
This session's audio-ingestion attempt returned no usable audio input, so
technical checks and score analysis are not presented as an assistant listening
review. That earlier technical report did not substitute for the subsequent composer acceptance.

The accepted v5 has 1,738 notes; v6 has **1,714**. All **718** used main
sample combinations pass actual trigger/output checks. The new transition
phrasing awaits composer audition. Three inherited simultaneous-attack spreads
in X exceed the conservative octave-per-hand screen; this revision adds none.
Full fingering/engraving remains deferred.

Current delivery: **5:38.28**, -15.7 LUFS integrated,
-1.0 dBFS true peak measured from the MP3. All 1,714 native note-on/off
pairs match and every track finishes with zero active voices.
