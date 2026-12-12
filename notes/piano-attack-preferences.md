# Piano attack preference — local LMMS/sfizz + Piano in 162 combination

Recorded 2026-10-22 from the composer's feedback on BBY A1 and BBY A1 X;
scope clarified in the subsequent discussion at the composer's request.
Updated 2026-10-23 after approval of the intermediate-attack auditions.

**This preference applies specifically to the following engine, recordings,
and playback configuration used together:**

- The project's locally patched **LMMS 1.2.2 + BBY SFZ adapter + sfizz 1.2.3**.
- **Ivy Audio Piano in 162, Purgatory Creek Korg edition**, privately converted
  from KSF recordings to the project's SFZ mapping: one recorded variant per
  pitch/dynamic, with close pedal-up and pedal-down recordings.
- The local SFZ response, `amp_veltrack=50`, and the release/resonance
  settings described below (v4 deliberately shortens the original releases). The historical A1 profile is mf-capped;
  the new X profile uses the approved intermediate attacks.

It is **not** a general preference for mp/mf playing on an acoustic piano,
other sample libraries, Ivy's different original SFZ edition, other engines,
or different filtering/envelopes/velocity curves. Reassess by audition if the
engine, recording edition, mapping, or response settings change. Recorded
layer labels describe this library's takes; they are not universal loudness
or brightness standards. Written dynamics and score velocities remain free.

## Preferred main attack range

Aim for the **clear, crisp attack of the accepted A1 v5 render**, while keeping
quiet passages and accompaniment quiet. A delicate arrangement should not
automatically acquire a muffled or veiled piano sound.

For this combination, the working default is **mezzo-piano through mezzo-forte recorded attacks,
centred on mezzo-forte for the principal melody**. Reserve piano/pianissimo
recordings for deliberately softer, more veiled colours rather than allowing
them to dominate merely because the accompaniment has low note velocities.
This mp–mf guidance is the practical interpretation of the requested A1-like
clarity; it is not a measured perceptual acceptance boundary for every note.

**Current approval:** the composer auditioned the intermediate mp–mf samples,
found them satisfactory, and approved smooth velocity-dependent attack blends
when useful. **Mp–mf should make up most of the music.** Colours outside that
range are permitted **only when a passage really needs them**; this is not
permission to spread the arrangement broadly across pp–f. This later
clarification supersedes the previous strict mf ceiling while retaining the
clear, restrained sound as the default.

Earlier forte recordings were judged too hard/noisy in context, not proven
technically defective. Use them sparingly and at modest blend weights for a
justified crest; use p/pp only for deliberate recession or exceptional colour.
The approval concerns the local engine/recording combination and the auditioned
mixing approach, not blanket sound-quality approval of every future render or
of the untested outer-layer blends. No separate approval is needed merely to
use an intermediate attack in this already authorized A1 X revision.

Preserve phrase dynamics and melody/accompaniment balance. Do not simply raise
all score velocities to reach the brighter sample layer: calibrate attack
selection separately from loudness where appropriate.

## What happened in A1 X

All compared renders use the same Ivy Audio Piano in 162 recordings from the
Purgatory Creek Korg edition. Accepted A1 v5 and the first A1 X render used
exactly the same instrument mapping. A1 X's lower note velocities selected
many more of the softer recorded layers:

| Main attack selection | Accepted A1 v5 | A1 X original | A1 X clarity v2 |
| --- | ---: | ---: | ---: |
| Pianissimo (pp) | 19 | 165 | 0 |
| Piano (p) | 143 | 734 | 212 |
| Mezzo-piano (mp) | 38 | 576 | 687 |
| Mezzo-forte (mf) | 1,721 | 263 | 839 |

These are note counts for main attacks, not counts including the additional
resonance voices. The mf shares are 89.6%, 15.1%, and 48.3%, respectively.
This supports a mismatch between the old mapping and the quieter performance
as a likely contributor to the reported muffling; it does not prove the only
perceptual cause. The arrangement's longer written holds can also affect clarity.

The historical clarity-v2 revision changed only the selection thresholds:

| Recording | Accepted A1 / original X velocity range | X clarity v2 velocity range |
| --- | --- | --- |
| pp | 1–21 | 1–12 |
| p | 22–38 | 13–22 |
| mp | 39–56 | 23–38 |
| mf | 57–127 | 39–127 |

These numbers describe the historical instrument mappings, **not a requirement
to constrain composition velocities to 23–127 or 39–127**. The clarity version
leaves score velocities and the compiled MIDI unchanged. It is an
arrangement-local profile; the accepted A1 instrument remains unchanged.

Clarity v2 increased measured high-frequency content, but the composer later
reported it still sounded noisy/cloudy compared with A1 v5, clarifying that
this meant lingering notes. It is not an accepted replacement for A1 v5.
Continuous v4 addresses that clarified overlap problem.

The composer has now approved use of the intermediate mp-to-mf attacks.
The [audition guide](intermediate-attack-auditions.md) retains their method and
comparison files. The bounded eight-second audition WAVs are not installed as
a full piano bank; the new X render builds full-length derived samples.

### A1 X continuous v4 application

The current mapping uses a smooth interpolation through pp at velocity 1, p at 8,
mp at 18, and mf at 60. It retains mf through 78, then approaches f at 112.
Most notes stay in **18–78**, exclusively mp–mf. These are instrument colour
anchors, not universal musical dynamic markings or a rule for future engines.

For this revision, **1,712 of 1,738 notes (98.5%)** use only mp–mf recordings.
Fourteen melody attacks in bars 183–190 use small mf–f blends (no more than
17.3% f by pre-normalization waveform amplitude); twelve accompaniment notes
in bars 199–201 move just below mp into p–mp as the coda fades. There are no
pure-f or pure-pp attacks. The outer colours have specific expressive roles.

## Intermediate attacks and sampler behavior

In the historical A1 and X clarity-v2 SFZ profiles, each note selected one recorded main attack using
`lovel`/`hivel`. Velocity also changes amplitude via `amp_veltrack=50`, so
loudness varies within a layer even though its source attack recording stays
the same. The layer boundaries are discrete; this is a mapping choice, not a
failure of LMMS or sfizz to play the notes correctly.

sfizz supports velocity crossfades (`xfin_lovel`, `xfin_hivel`, `xfout_lovel`,
`xfout_hivel`), and the repository profile generator has an experimental
crossfade option. Blending adjacent recordings can approximate intermediate
timbres. It mixes existing strikes; this instrument does not physically model
a new hammer/string attack for every intermediate playing strength.

The approved X implementation blends full-length adjacent recordings offline
for each pitch/velocity required by the compiled score, using the auditioned
250 ms attack-level matching before and after a linear waveform mix. Smooth
weights connect the recorded colours; each note plays one resulting waveform.
The source takes and accepted A1 instrument remain unchanged.

“Continuous” means smooth attack interpolation at the available **127 MIDI 1
note-on velocity values**, not infinite velocity resolution or continuous
change during a held note. It is not physical synthesis of new strikes. The
builder accepts every MIDI velocity, but generates only the current score's
pitch/velocity combinations; rerender after score edits to update coverage.
Earlier phase-interaction concerns remain listening considerations, not a ban
on the now-approved blends. Sample resampling is a separate operation.

## Pedal and resonance

There are no programmed sustain-pedal presses in these renders.
The three historical A1/X comparisons use a quiet **pedal-down recording** as a resonance
layer beneath each close, pedal-up attack: −18 dB, first 300 ms skipped, 80 ms
fade-in, 1.2 s release. Those historical main releases were 650 ms.

Clarity v2 did not change these settings, add EQ, or alter sample waveforms.
Continuous v3 used the fixed mf resonance from the approved phrase auditions.
The composer subsequently clarified that v2 sounded cloudy because notes
lingered. **Continuous v4** therefore retains that mf source colour but lowers
its level from −18 to **−24 dB** and shortens its release from 1.2 to **0.65 s**.
The 300 ms skip and 80 ms fade-in remain. Main releases now depend on register:
**280 ms below C3, 380 ms C3–B3, 500 ms C4–B4, and 600 ms from C5 up**.
Accompaniment holds are also shorter; melody holds remain unchanged. No EQ,
noise gate, denoising, or blanket pitch transposition is added. Resonance
loudness still follows velocity. Its source colour does not
follow the new main-attack blends. No pedal controller support is claimed for
this arrangement-specific instrument. Absence of pedal commands must not be described as absence of
pedal-down recordings or resonance.

## Evidence and implementation

- [Accepted A1 sound and previous crossfade experiments](../docs/production.md)
- [A1 render manifest](../bkp/records/bby_a1/bby_a1-piano162-mf-cap-resonance-v5.json)
- [Original X manifest](../bkp/bby_a1_x/v1/render-report.json)
- [Current X render manifest](../bkp/records/bby_a1_x/render-report.json)
- [X clarity comparison measurements](../bkp/bby_a1_x/clarity-v2/clarity-comparison.json)
- [General profile generator](../src/bby_compose/piano_profile.py)
- [Historical X threshold mapping](../bkp/bby_a1_x/clarity_profile.py)
- [Current X continuous blend builder](../compose/bby_a1_x/continuous_profile.py)
- [SFZ velocity crossfade semantics](https://sfzformat.com/opcodes/xfin_lovel/)
- [SFZ amplitude/velocity semantics](https://sfzformat.com/opcodes/amp_veltrack/)

The note records the composer’s listening approval and its scope. Successful
rendering and spectrum measurements alone still do not establish acceptance
of a newly rendered whole performance.

## V5 correction: velocity-boundary playback defect

The composer subsequently heard missing prelude and later melody notes in v4.
This was a rendering defect, not an intended effect of delicacy, pedal, or
shorter holds. Exact single-velocity SFZ regions in the continuous bank exposed
a rounding mismatch in this specific sfizz build: some MIDI values fell just
below their parsed lower boundary. V4 lost 98 main attacks (16 Cantabile),
while another 136 notes selected the previous velocity's waveform. Resonance
could still sound. The earlier native note totals measured events delivered
and did not establish that every main attack actually played.

V5 preserves v4's score, velocities, sample waveforms, releases and resonance.
It fixes the mapping with half-step boundaries and adds actual-engine checks
for all 127 velocity values and every used pitch/velocity sample, with resonance
removed during the probe. All 724 used pairs trigger the intended main sample
and produce nonzero audio. The mp–mf preference and approval remain as above.
See [the full diagnosis](bby-a1-x-missing-attacks.md).
