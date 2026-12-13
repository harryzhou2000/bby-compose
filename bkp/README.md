# BBY archive

Edit the three [current compositions](../README.md#current-piano-scores-and-renders) in `compose/`.
This directory keeps older editions and supporting records out of the working scores.

## Earlier music

Each edition folder contains the LilyPond score and its playback source.
The [version guide](../VERSIONS.md) identifies the Git tags for complete historical checkouts.

| Family | Editions |
| --- | --- |
| Historical main | [bby_main](bby_main/) |
| Signal and Answer | [short v1](bby_a1_signal/short-v1/) · 64 bars, [three statements v2](bby_a1_signal/three-statements-v2/) · 173 bars, [Barcarola v3](bby_a1_signal/barcarola-v3/) · 191 bars, [Invenzione v4](bby_a1_signal/invention-v4/) · 191 bars |
| X | [v1](bby_a1_x/v1/), [clarity v2](bby_a1_x/clarity-v2/), [continuous v3](bby_a1_x/continuous-v3/), [v4](bby_a1_x/continuous-v4/), [accepted v5](bby_a1_x/continuous-v5/), [v6](bby_a1_x/continuous-v6/), [v7](bby_a1_x/continuous-v7/) |
| X1 | [march v1](bby_a1_x1/march-v1/), [hybrid v2](bby_a1_x1/hybrid-v2/), [v3](bby_a1_x1/hybrid-v3/), [v4](bby_a1_x1/hybrid-v4/) |

Signal and Answer v2–v4 use the [106-note TV score](space-battleship-yamato/opening-106.ly)
that predates the two restored Gs. Its timing and rests are part of those editions.

X v1 and v2 share a score and touch. The same holds for v4 and v5.
Their renders differ. The v1–v4 pairs were recovered from local snapshots
and checked against both hashes in each edition's render report. Complete
historical render environments for those four versions were never tagged.

The [intermediate X1 v3 draft](bby_a1_x1/hybrid-v3-draft/) preserves the
distinct score saved before the texture change. Its report refers to a
superseded render. The numbered v3 folder holds the tagged edition.

## Records and recordings

- [A1 records](records/bby_a1/), [X records](records/bby_a1_x/) and
  [X1 records](records/bby_a1_x1/) hold the original reports. Paths inside them
  describe the rendering session. Future runs write new reports in `build/`.
- The local `bkp/local/audio/` directory holds one lossless FLAC per earlier
  X or X1 delivery and the historical main preview. The unnumbered
  `bby_a1_x.flac` is X v1. From that directory, run `sha256sum -c SHA256SUMS`.
  To reconstruct an original WAV, use
  `flac -d --keep-foreign-metadata-if-present filename.flac` and compare
  its hash with `original-wav.sha256`.
- The private `bkp/local/build-records.zip` contains old build reports,
  MIDI and LMMS intermediates, scripts and logs under their original paths.
  Its `inventory.tsv` lists removed build files by size, modification time,
  inode and path. Superseded sample banks, scratch audio, diagnostic clips
  and previews of the same A1 score were pruned.
- The local recordings and ZIP are ignored by Git. The published X and X1
  [release](../VERSIONS.md#published-x-and-x1-snapshot) remains unchanged.
