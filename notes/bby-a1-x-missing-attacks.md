# BBY A1 X v5: restoration of missing attacks

The composer reported missing notes near the prelude and in later melody
passages on 2026-10-23. The report was confirmed in the actual local sampler.
This is a playback defect, not an intentional compositional or pedal effect.

## Cause and scope

V3/v4's arrangement-specific continuous bank used one SFZ region per required
pitch/velocity pair, with `lovel=v hivel=v`. In the installed patched sfizz
1.2.3 binary, normalized note-on values and parsed lower boundaries differ by
one floating-point step at certain velocities. For example, velocity 52 arrives
as `0.4094488024711609`, but `lovel=52` becomes `0.4094488322734833`.
The note therefore fails that region's lower-bound test.

Across v4's 724 unique pitch/velocity combinations, 33 had no matching main
region and 38 matched the preceding velocity's region. The actual performance
contains 98 notes without their main attack and 136 with a neighboring attack.
The problematic used velocities are 18, 26, 36, 52 and 72. This diagnosis is
specific to this compiled sfizz engine and the exact-velocity SFZ mapping; it
is not evidence of damaged Piano in 162 recordings or a general inability to
play intermediate attacks.

| Part | Notes without the main attack |
| --- | ---: |
| Cantabile | 16 |
| Inner voice | 17 |
| Bass | 4 |
| Filigree | 61 |
| Total | 98 |

Four missing Cantabile attacks occur in the prelude: approximately 0:08.81,
0:18.34, 0:18.86 and 0:19.38 (bars 5, 9 and 10). Later examples include
0:35.40, 1:35.95, 2:56.82 in the Scarlet Scarf interlude, 3:27.53, and 4:03.60.
Times are derived from score tempo; native render scheduling can differ slightly.

The separate pedal-recording resonance region continued to trigger. Therefore
these events could produce a faint, blurred sound rather than total silence.
V4's reduced resonance could make the absent main attacks more apparent.
That last perceptual explanation is an inference, not an assistant audition.

## Correction

V5 moves boundaries halfway between integer velocities. In this sfizz engine,
`hivel <= 126` is internally expanded by one MIDI unit to fill the fractional
gap. Accordingly the generator writes `lovel=v-0.5 hivel=v-0.5`, except the
top bin uses `hivel=127`. The effective bins enclose exactly the intended integer
value, with ample distance from rounding boundaries. No neighboring integer
triggers the same region, and there are no duplicated main voices.

V5 changes no score notes, onsets, durations, tempo, velocities, track gain,
release, resonance, or waveform blending. All 724 generated waveform hashes
match v4; source recordings and the accepted A1 instrument are unchanged.
Both the prelude and later melody are restored through the mapping correction.

## Verification and limits

`compose/bby_a1_x/validate_profile.py` loads the installed sampler through its
C API before each production render. It tests all 127 integer velocity bins,
reads the engine's actual normalized trigger values and parsed region bounds,
checks the intended sample filename, and plays every used pitch/velocity pair
with resonance removed. Each pair must produce exactly one main voice and
finite, nonzero attack audio over 5,120 frames at 48 kHz. All 724 pairs pass.
Running the same validator against v4 fails, providing a regression check.

The earlier score/MIDI/LMMS event-total checks were correct about event delivery
but insufficient to detect silent main samples. V5 retains those checks and
adds the sample-level checks above. Score pitch/onset/part multisets also match
v2 exactly (1,738 notes), ruling out deleted notes in the later score edits.
The full render remains subject to the composer's listening judgment.

See the [attack audit](../bkp/bby_a1_x/continuous-v5/missing-attacks-v5.json)
and the [v4](../bkp/bby_a1_x/continuous-v4/render-report.json) and
[v5](../bkp/bby_a1_x/continuous-v5/render-report.json) render reports.
The local `bkp/local/build-records.zip` preserves the v4 probe and zone audit
and the v5 trigger audit under their original build paths.
