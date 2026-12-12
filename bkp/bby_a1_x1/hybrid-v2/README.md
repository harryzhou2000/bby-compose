> Historical checkpoint at commit `09c7c1594e27e87c0eec986fdcc2285839a315cd`.

# BBY A1 X1 — Marcia ibrida, hybrid v2

Solo piano combining the original march with fuller chordal melody and
metal-inspired rhythmic passages. This revision responds to the composer's
2026-10-23 feedback: add hybrid beats in later repetitions, strengthen and
brighten the melody hand, and slow the third return around 3:40.

The editable note/rhythm/tempo authority remains [bby_a1_x1.ly](https://github.com/harryzhou2000/bby-compose/blob/09c7c1594e27e87c0eec986fdcc2285839a315cd/compose/bby_a1_x1/bby_a1_x1.ly).
Its [performance sidecar](https://github.com/harryzhou2000/bby-compose/blob/09c7c1594e27e87c0eec986fdcc2285839a315cd/compose/bby_a1_x1/bby_a1_x1.performance.json) supplies touch and voice
mapping. Original A1, accepted X, and the first X1 audio remain available.

## What changed

**A fuller melody hand.** The original 439 Cantabile notes keep every pitch,
notated onset and duration. An additional melody-harmony layer supplies 809
notes: 571 close chord tones, 86 lower-octave reinforcements, 85 upper-octave
reinforcements, 54 interior tenor-chord tones and 13 short inner responses.
Long pillars receive triads/octaves; quick passing notes stay lighter. Low
melody statements open upward, while louder phrases keep the tune projected
above supporting chord tones. Inherited melodic runs around bars 139–157
are preserved and receive a clearer touch.

**Hybrid later repetitions.** Bars 75–83 introduce galloping rhythms using
eighth and sixteenth notes. Bars 96–107 use 3+3+2 accents across an eighth-note
grid. The third return and finale combine short low chugs, accented open fifths
and syncopated chord answers. These are piano articulations and voicings, not
added drums, distorted guitar or a separate band. Earlier march sections and
the Scarlet Scarf interlude provide contrast.

**A broader third return.** Bar 145, formerly about 3:38 in X1 v1, starts at
approximately 3:39 in v2, with tempo reduced from **180 to 152 BPM**. The next
march at bar 158 moves from **180 to 156 BPM**. The approach eases to 164;
the hand exchange and finale also have more space at about 160–166 BPM.

The five named layers represent one piano. Redundant accompaniment gives way
at melody-chord onsets; selected hand-exchange bass notes move up an octave
for reach. Same-key collisions are resolved in favour of the main line. The
original 439-note line and the transition/third-return runs are not sacrificed
to accommodate added chords.

## Form and intended character

| Start | Bars | Character |
| --- | --- | --- |
| 0:00 | 1–15 | Sparkling prelude with gently voiced melody support |
| 0:30 | 16–27 | First call, fuller and projected |
| 0:46 | 28–48 | Clear march and flowing chorus |
| 1:15 | 49–62 | Broad first crest and breathing cadence |
| 1:34 | 63–74 | Bright octave-supported tenor statement |
| 1:51 | 75–83 | First metal-inspired gallop |
| 2:03 | 84–95 | Widening chordal chorus |
| 2:20 | 96–110 | Syncopated second crest, then relaxation |
| 2:41 | 111–124 | Scarlet Scarf: lyricism with warmer inner harmony |
| 3:10 | 125–144 | Chordal recollection and clear melodic runs |
| 3:39 | 145–157 | Slower, heavier third return at 152 BPM |
| 4:00 | 158–167 | Upper melody in full chords, measured tread |
| 4:15 | 168–179 | Reinforced tenor under treble movement |
| 4:33 | 180–193 | Final heavy riff and broad melodic crest |
| 4:55 | 194–202 | Original X1 coda, receding warmth |

Times follow score tempo and may differ slightly from native block scheduling.
The Scarlet Scarf attribution (真赤なスカーフ / Makka na Scarf) was supplied by
the composer. This arrangement uses the supplied A1/X material.

## Sound and verification

There are 3,124 notes. **3,098 (99.17%) use only mp–mf recorded colours** in
the approved continuous bank. The fourteen modest mf–f crest attacks and twelve
p–mp fading-coda attacks are the same exceptions as before. The engine/sample
preference remains specific to LMMS 1.2.2 + the BBY SFZ adapter + patched sfizz
1.2.3 with Piano in 162's Purgatory Creek Korg recordings.

The v5 velocity-boundary fix and actual-sampler probes remain mandatory.
All **837 used pitch/velocity combinations** trigger exactly one intended main
sample with finite, nonzero attack audio in the resonance-free probe, and all
127 velocity boundary checks pass. The existing shorter register-dependent
releases and −24 dB sampled resonance remain; no added reverb, sustain presses,
EQ, distortion, compressor or limiter is applied. The final gain is constant.

[score-comparison.json](https://github.com/harryzhou2000/bby-compose/blob/09c7c1594e27e87c0eec986fdcc2285839a315cd/compose/bby_a1_x1/score-comparison.json) checks retained melody/run
identities, exact compiled pitches/timing/velocities, tempo reduction, same-key
collisions and a simultaneous two-hand reach screen. Each simultaneous attack
can be divided into two groups of at most five notes within an octave. That
screen is not a complete fingering or sustained-hand-span proof.
[hybrid-v2-changes.json](https://github.com/harryzhou2000/bby-compose/blob/09c7c1594e27e87c0eec986fdcc2285839a315cd/compose/bby_a1_x1/hybrid-v2-changes.json) records the actual edits.
[render-report.json](https://github.com/harryzhou2000/bby-compose/blob/09c7c1594e27e87c0eec986fdcc2285839a315cd/compose/bby_a1_x1/render-report.json) records production validation.
These technical checks do not claim listening approval; hybrid v2 awaits the
composer's audition.

## Render and delivery

```sh
uv run python compose/bby_a1_x1/render.py
```

- `build/audio/bby_a1_x1-hybrid-v2.mp3` — stereo, 320 kbps.
- `build/audio/bby_a1_x1-hybrid-v2.wav` — stereo, 48 kHz, 24-bit.
- `build/audio/bby_a1_x1-v1-v2-hybrid-comparison.mp3` — v1 then v2 for the
  second-repeat gallop and the third return, with each pair matched in level.
- [delivery.json](https://github.com/harryzhou2000/bby-compose/blob/09c7c1594e27e87c0eec986fdcc2285839a315cd/compose/bby_a1_x1/delivery.json) — measured delivery properties and comparison chapters.
- `build/bby_a1_x1-hybrid-v2/sample-trigger-audit.json` — individual probes.

Edit the LilyPond score first, update matching sidecar identities/touch, and
rerender. The instrument covers the current score's pitch/velocity pairs and
rebuilds after edits. It has no pedal-down controller bank.

The [march-v1 checkpoint](https://github.com/harryzhou2000/bby-compose/tree/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1)
retains the previous score and documentation. Historical reports are also saved
under `history/march-v1/`. Original audio stays at
`build/audio/bby_a1_x1-march-v1.mp3`; generated audio and private samples remain
outside Git.

Current delivery: **5:20.97**, -16.3 LUFS integrated and
-1.0 dBFS true peak measured from the MP3. All 3,124 native note-on/off pairs
match; all tracks finish with zero active voices.
