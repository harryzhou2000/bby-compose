# BBY A1 X1 — Marcia luminosa

A brighter solo-piano march variation of the composer's accepted
[BBY A1 X](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x/README.md), requested on 2026-10-23. The composer chose
to keep piano while seeking more of the original A1's march-band energy.

The editable pitch/rhythm/tempo authority is [bby_a1_x1.ly](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1/bby_a1_x1.ly).
Its [performance sidecar](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1/bby_a1_x1.performance.json) holds touch and voice
mapping. Original A1 and accepted X are preserved as separate editions.

## Musical changes

- **Firm tread:** regular root/fifth bass motion and short beat-2/4 chord
  responses replace much of X's sustained accompaniment. In bars 16–110 and
  125–193, distinct bass attacks on quarter-note beats rise from 227 to 610.
- **Brighter voicing:** the prelude accompaniment moves an octave higher;
  selected long melodic arrivals receive restrained lower-octave reinforcement.
  The intended colour is clear and buoyant, with no treble EQ boost.
- **More forward motion:** principal marches reach 180 BPM, matching A1's
  main tempo. Most calls and choruses are 168–176. Cadential tempo changes
  remain, but their number falls from X's 134 to 73 so the pulse stays steadier.
- **Developed returns:** compact eighth-note bass figures recall A1's later
  rhythmic activity; occasional eighth-note chord pickups lead into new phrases.
- **Singing contrast:** all 439 Cantabile notes retain their pitches, notated
  positions and lengths. The full Scarlet Scarf interlude and coda retain all
  note identities and holds. Tempo and touch vary, so elapsed times differ.

The 202-bar form now contains **2,310 notes**, compared with X's 1,738. More
notes alone do not establish a stronger march; the changes specifically put
bass and chord attacks onto a clear beat pattern, with the melody above them.
Four named parts remain layers of one piano rather than four instruments.

## Form and intended character

| Start | Bars | Character |
| --- | --- | --- |
| 0:00 | 1–15 | Clear, sparkling prelude over a gentle two-beat tread |
| 0:30 | 16–27 | First call, with a brass-like singing tone |
| 0:46 | 28–36 | Firm march, short buoyant chord answers |
| 0:58 | 37–48 | Open, flowing chorus above a steady pulse |
| 1:15 | 49–62 | First broad crest, then a breathing cadence |
| 1:34 | 63–95 | Grounded tenor statement, low march, widening chorus |
| 2:20 | 96–110 | Second crest, purposeful and spacious |
| 2:41 | 111–124 | Scarlet Scarf: tenderness and lyrical contrast |
| 3:10 | 125–144 | Regain the tread, then lighter call and response |
| 3:38 | 145–167 | Moving bass under the developed return and upper march |
| 4:09 | 168–179 | Tenor melody with treble ostinato and lean bass pulse |
| 4:26 | 180–193 | Final drive, broad statement, strongest crest |
| 4:46 | 194–202 | Warm retreat into X's quiet coda |

The Scarlet Scarf attribution (真赤なスカーフ / Makka na Scarf) was supplied by
the composer. This revision draws on the supplied A1/X scores; no new
transcription or identification of an external recording is claimed.

## Instrument and checks

The local LMMS 1.2.2 / BBY SFZ adapter / patched sfizz 1.2.3 uses Piano in 162's
Purgatory Creek Korg recordings, with the approved continuous attack blending.
**2,284 of 2,310 notes (98.87%) use only mp–mf.** X's fourteen small mf–f
crest blends and twelve p–mp fading-coda notes remain the only exceptions.
See the [scoped preference](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/notes/piano-attack-preferences.md).

The v5 velocity-boundary correction is retained. Before rendering,
[validate_profile.py](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1/validate_profile.py) checks every MIDI velocity boundary
and all 757 used pitch/velocity combinations through the real sampler, with
resonance removed. Each intended main attack must trigger exactly one voice
and produce finite nonzero audio; resonance cannot conceal a missing attack.

X's shorter register-dependent releases and −24 dB sampled resonance remain.
There are no sustain-controller presses, compressor, limiter, EQ, or added
reverb. Mastering applies a single constant gain. Source recordings and the
accepted A1 and X profiles are unchanged.

[score-comparison.json](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1/score-comparison.json) verifies the retained melody,
interlude/coda identities, compiled note velocities, absence of simultaneous
same-key duplicates or overlaps, and the beat-count comparison.
[render-report.json](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1/render-report.json) records the completed render and
actual sample-trigger checks. These checks establish data and engine behavior,
not a listening endorsement or a fully fingered concert edition. X1 awaits the
composer's audition.

## Render and edit

```sh
uv run python compose/bby_a1_x1/render.py
```

- `build/audio/bby_a1_x1-march-v1.mp3` — stereo MP3, 320 kbps.
- `build/audio/bby_a1_x1-march-v1.wav` — stereo, 48 kHz, 24-bit.
- `build/audio/bby_a1_x-then-x1-march-comparison.mp3` — the first march,
  then the final return; X followed by X1 for each, matched in level.
- [delivery.json](https://github.com/harryzhou2000/bby-compose/blob/aad81fbac0691636c2c4b55ec893367ddf54ed7f/compose/bby_a1_x1/delivery.json) — measured loudness, hashes and comparison chapters.
- `build/bby_a1_x1-march-v1/bby_a1_x1.midi` — compiled notes and touch.
- `build/bby_a1_x1-march-v1/sample-trigger-audit.json` — all sample probes.

Edit the LilyPond score first, update the sidecar's matching note identities
and touch, then rerender. The arrangement-specific instrument rebuilds sample
coverage when pitch/velocity pairs change. It supports no sustain CC64 bank.
Generated audio and private samples stay outside Git.

First delivery: **5:12.53**. All 2,310 native note-on/off
pairs match, all tracks decay to zero active voices, and all 757 required main
attacks pass the sample probes. The MP3 is −16.1 LUFS integrated with a
−1.0 dBFS true peak (see the measured delivery metadata for exact values).
