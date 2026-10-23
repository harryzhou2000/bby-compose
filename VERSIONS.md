# Composition versions and secured renders

**Latest X: continuous v8. Latest X1: hybrid v5.** These are separate version sequences; X1 v5 is not an older X v8.

[Download the secured snapshot](https://github.com/harryzhou2000/bby-compose/releases/tag/bby-a1-x-v8-x1-v5) — full MP3s, lossless WAVs, comparison clips, score bundles and checksums.

| Composition | Latest edition | MP3 | Lossless WAV | Source checkpoint |
| --- | --- | --- | --- | --- |
| X | **continuous-v8** | [Download MP3](https://github.com/harryzhou2000/bby-compose/releases/download/bby-a1-x-v8-x1-v5/bby_a1_x-continuous-v8.mp3) | [Download WAV](https://github.com/harryzhou2000/bby-compose/releases/download/bby-a1-x-v8-x1-v5/bby_a1_x-continuous-v8.wav) | [bby-a1-x-continuous-v8](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x-continuous-v8) |
| X1 | **hybrid-v5** | [Download MP3](https://github.com/harryzhou2000/bby-compose/releases/download/bby-a1-x-v8-x1-v5/bby_a1_x1-hybrid-v5.mp3) | [Download WAV](https://github.com/harryzhou2000/bby-compose/releases/download/bby-a1-x-v8-x1-v5/bby_a1_x1-hybrid-v5.wav) | [bby-a1-x1-hybrid-v5](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x1-hybrid-v5) |

The latest music is pinned to source commit [`4e01c2a`](https://github.com/harryzhou2000/bby-compose/commit/4e01c2ab6a325eef129b181edfa371e7436246a7). The combined release tag `bby-a1-x-v8-x1-v5` also includes this version index and the backup manifests.

## What is preserved

- Git contains the editable scores, exact performance data, render implementation and validation records. Each recoverable edition below has an annotated tag.
- The release stores the actual latest MP3 and 48 kHz / 24-bit WAV files outside the ignored local `build/` directory.
- Each edition includes a ZIP of its exact score, touch, renderer and reports, plus a JSON manifest and a SHA-256 checksum file.
- The original A1 source and accepted X continuous-v5 checkpoint remain unchanged. Older tags preserve sources; older rendered audio is not included in this release.
- Latest means the newest requested revision. X continuous v5 is the composer-accepted baseline; the subsequent editions await listening approval.

## Recoverable source editions

| Family | Version | Source commit | Meaning |
| --- | --- | --- | --- |
| X | [continuous-v5](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x-continuous-v5) | [`f8cb401`](https://github.com/harryzhou2000/bby-compose/commit/f8cb401500ce17dba6206e9a0601612e281f72d3) | Composer-accepted baseline |
| X | [continuous-v6](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x-continuous-v6) | [`4d58e36`](https://github.com/harryzhou2000/bby-compose/commit/4d58e36d839c1d147e56a126a1f14b8db460fd62) | Connected D–B♭–C transitions and varied accompaniment |
| X | [continuous-v7](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x-continuous-v7) | [`b5ce523`](https://github.com/harryzhou2000/bby-compose/commit/b5ce523ccd0b93d441111e1f1adef88d601a3b94) | Continuous support, original runs and slower recollection |
| X | [continuous-v8](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x-continuous-v8) | [`4e01c2a`](https://github.com/harryzhou2000/bby-compose/commit/4e01c2ab6a325eef129b181edfa371e7436246a7) | Latest X: interwoven late march and supported scale handoff |
| X1 | [march-v1](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x1-march-v1) | [`aad81fb`](https://github.com/harryzhou2000/bby-compose/commit/aad81fbac0691636c2c4b55ec893367ddf54ed7f) | First bright piano march |
| X1 | [hybrid-v2](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x1-hybrid-v2) | [`09c7c15`](https://github.com/harryzhou2000/bby-compose/commit/09c7c1594e27e87c0eec986fdcc2285839a315cd) | Fuller melody, hybrid rhythms and slower third return |
| X1 | [hybrid-v3](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x1-hybrid-v3) | [`4d58e36`](https://github.com/harryzhou2000/bby-compose/commit/4d58e36d839c1d147e56a126a1f14b8db460fd62) | Restored prelude, clearer melody, human bass and connected tails |
| X1 | [hybrid-v4](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x1-hybrid-v4) | [`b5ce523`](https://github.com/harryzhou2000/bby-compose/commit/b5ce523ccd0b93d441111e1f1adef88d601a3b94) | Continuous support, restored runs, lower second chorus and slower recollection |
| X1 | [hybrid-v5](https://github.com/harryzhou2000/bby-compose/tree/bby-a1-x1-hybrid-v5) | [`4e01c2a`](https://github.com/harryzhou2000/bby-compose/commit/4e01c2ab6a325eef129b181edfa371e7436246a7) | Latest X1: interwoven melodic march and supported scale handoff |

The earliest X v1–v4 experiments have historical render/diagnosis records, but were not committed as separate complete score checkpoints. They are not given misleading source tags here.

## Restore and verify

For playback, download the full MP3 or WAV from the table. The release copies preserve the exact delivered audio without needing the private instrument recordings.

To recover an editable edition without disturbing a working checkout:

```sh
git fetch origin --tags
git worktree add --detach ../bby-a1-x-v8 bby-a1-x-continuous-v8
git worktree add --detach ../bby-a1-x1-v5 bby-a1-x1-hybrid-v5
```

For each edition, download all its assets into one folder, then run the matching checksum file:

```sh
sha256sum -c bby-a1-x-continuous-v8.sha256
sha256sum -c bby-a1-x1-hybrid-v5.sha256
```

[Machine-readable index](releases/index.json), [X manifest](releases/bby-a1-x-continuous-v8.json), [X1 manifest](releases/bby-a1-x1-hybrid-v5.json).

[Remote verification record](releases/bby-a1-x-v8-x1-v5.verification.json): all
12 uploaded asset SHA-256 digests and byte counts match the local originals,
and all nine edition tags point to the expected render-producing commits.

The full repository at each edition tag contains the shared render code. Rerendering requires the documented local LMMS/sfizz setup and privately obtained Piano in 162 recordings; those recordings and local tool binaries are not release assets.

## Version policy

Keep published edition tags and release assets fixed. Any change to music, touch, tempo or delivered audio gets a new version and a new checkpoint; update this index to identify the latest edition in each family. Do not replace an old named render with new content. These are ordinary Git/GitHub checkpoints; this does not claim administrator-proof immutability.
