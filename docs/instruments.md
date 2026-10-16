# Audio engines and instrument libraries

Production setup now uses native LMMS plus a pinned sfizz adapter and an
Ivy-authorized Piano in 162 Korg edition converted privately to SFZ. See
[production notes](production.md) for the installed edition and its limits.

Research checked 2026-10-17. These are candidates to audition, not claims that
we have compared their sound. Engine source licenses and sample licenses are
separate. Large instruments belong in ignored `instruments/`, with source,
version, checksum and license recorded when acquired.

## Engine choice

- **FluidSynth**: open-source LGPL-2.1 engine for SF2/SF3, with deterministic
  offline MIDI rendering. This is the implemented backend and a good preview
  baseline. It does not load SFZ or Kontakt libraries.
  [Source](https://github.com/FluidSynth/fluidsynth),
  [formats](https://www.fluidsynth.org/wiki/GettingStarted/).
- **sfizz**: BSD-2-Clause SFZ engine with C/C++ API and an offline renderer;
  a candidate for richer multisampled piano instruments. Its upstream library
  repository is archived as of June 21, 2026, so evaluate maintenance or a fork
  before making it a long-term dependency. Compatibility depends on each
  library's SFZ opcodes, particularly ARIA extensions. No SFZ backend has been
  installed or validated when this initial research was written; the production
  setup above now validates the pinned engine and custom mapping.
  [Source and status](https://github.com/sfztools/sfizz),
  [renderer build](https://sfztools.github.io/sfizz/development/build/).

Build our own **rendering host** around established engines: note scheduling,
velocity curves, pedal controls, instrument selection, stems, gain, room effects,
and reproducible render manifests. The first part is implemented here. A new
DSP/sampling engine is possible, but high-quality piano playback also needs
streaming, interpolation, velocity crossfades, release samples, pedal/resonance
behavior, and good source recordings. A new physical Steinway model would be
a substantially larger acoustics project.

LMMS components can be reused under their applicable licenses, but extracting
the LMMS application internals adds host/Qt dependencies. Its SF2 player already
uses FluidSynth, so directly using that upstream engine is the practical reuse
route. The Windows NeoPiano DLL referenced by BBY is an external plugin and is
not provided by LMMS or this repository.
[LMMS SF2 player source](https://github.com/LMMS/lmms/blob/v1.2.2/plugins/sf2_player/sf2_player.cpp),
[LMMS licensing](https://github.com/LMMS/lmms).

## Piano candidates

| Library | Instrument and detail | Availability / license |
| --- | --- | --- |
| **Piano in 162, Ivy Audio** | Steinway Model B; five dynamic levels, two round robins, pedal-up/down samples, two microphone positions; about 4.9 GB | Free SFZ/Kontakt download. Do not treat this as CC0/open redistribution: confirm the license bundled with the download. Publisher currently says direct downloads will return and lists BitTorrent downloads. |
| **Splendid Grand Piano** | Steinway samples; about 77 MB; useful lightweight audition candidate | SFZ Instruments lists public domain. Older, smaller library; sound quality needs auditioning. |
| **Salamander Grand Piano** | Yamaha C5, not Steinway; 16 velocity layers, 48 kHz/24-bit source | CC BY 3.0. A useful open sample baseline. The linked remapping uses SFZ v2/ARIA extensions, so player compatibility must be checked. |
| **VCSL Keys** | Three grands, two uprights and five harpsichords | CC0; SFZ plus raw samples. Particularly convenient for modifying and redistributing our own instruments. |
| **Pianoteq Steinway packs** | Authorized Steinway physical models; Linux supported | Commercial proprietary alternative if sound/playability matters more than open source; models rather than reusable source recordings. |

Sources:
[Piano in 162 instrument details](https://sfzinstruments.github.io/pianos/in_162/),
[Ivy Audio downloads](https://ivyaudio.com/freebies),
[sample-content copyright note from a conversion project](https://github.com/lzap/Piano162Logic),
[Splendid Grand](https://sfzinstruments.github.io/pianos/splendid_grand_piano/),
[Salamander description](https://sfzinstruments.github.io/pianos/salamander/),
[Salamander license and compatibility](https://github.com/sfzinstruments/SalamanderGrandPiano),
[VCSL Keys publisher and license](https://versilian-studios.com/vcsl-keys/),
[Pianoteq instruments](https://www.modartt.com/user_manual?product=pianoteq).

My suggested audition order is Piano in 162 for a detailed free Steinway, then
Splendid Grand for a lightweight Steinway. Salamander is an open alternative
when the exact piano brand is flexible. None of these large libraries has been
downloaded during this initial comparison; Piano in 162 was subsequently
selected and acquired as described in the production notes.

## Beyond piano

**VSCO 2 Community Edition** offers a CC0 orchestral sample library, including
strings, winds, brass and percussion, in SFZ and raw WAV versions. **VCSL** is a
broader CC0 collection of orchestral and world instruments. Both are good
sources for building our own mappings. Pianobook has many free character
instruments, including Steinways, but each pack's format and terms need checking;
free use in recordings does not by itself establish open sample redistribution.

[VSCO 2 CE publisher and license](https://versilian-studios.com/vsco-community/),
[VCSL source and CC0 license](https://github.com/sgossner/VCSL),
[Pianobook terms](https://www.pianobook.co.uk/terms-conditions/).
