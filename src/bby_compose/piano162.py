"""Private SFZ mapping of the Ivy-authorized Purgatory Creek Piano in 162 edition.

Reads documented Korg KMP/KSF chunks; does not reconstruct PCG synthesis patches.
No samples are bundled or redistributed with this code.
"""
from pathlib import Path
import argparse
import json
import struct

import numpy as np
import soundfile as sf

from .production import sha256

LAYERS = [(0, 101, 127, "forte"), (2, 76, 100, "mezzoforte"),
          (4, 51, 75, "mezzopiano"), (6, 26, 50, "piano"), (8, 1, 25, "pianissimo")]


def chunks(data):
    result = {}
    offset = 0
    while offset < len(data):
        if offset+8 > len(data):
            raise ValueError("Truncated Korg chunk header")
        kind = data[offset:offset+4].decode("ascii")
        length = int.from_bytes(data[offset+4:offset+8], "big")
        end = offset+8+length
        if end > len(data) or kind in result:
            raise ValueError("Invalid or duplicate Korg chunk")
        result[kind] = data[offset+8:end]
        offset = end
    return result


def mappings(path):
    content = chunks(path.read_bytes())
    records = content["RLP1"]
    if len(records) % 18:
        raise ValueError("Invalid KMP region table")
    result = {}
    lower = 0
    for offset in range(0, len(records), 18):
        record = records[offset:offset+18]
        root, top, tune, gain, pan, cutoff = struct.unpack("BBbbBB", record[:6])
        filename = record[6:].decode("ascii").rstrip("\0")
        if filename != "SKIPPEDSAMPL":
            if lower != root or top != root or tune != 0:
                raise ValueError("Expected chromatic, untransposed Piano in 162 samples")
            result[root] = dict(path=path.with_suffix("")/filename, tune=tune,
                                gain=gain, pan=pan, cutoff=cutoff)
        lower = top+1
    return result


def read_ksf(path):
    content = chunks(path.read_bytes())
    info = content["SMD1"]
    rate = int.from_bytes(info[:4], "big")
    attributes, loop_tune, channels, bits = info[4:8]
    frames = int.from_bytes(info[8:12], "big")
    if channels != 1 or bits != 16 or len(info[12:]) != frames*2:
        raise ValueError("Expected complete mono 16-bit KSF PCM")
    if attributes & 0x10:  # Documented compression flag; never interpret compressed bytes as PCM.
        raise ValueError("Compressed KSF samples are not supported")
    samples = np.frombuffer(info, dtype=">i2", offset=12).astype(np.int16)
    parameters = content["SMP1"]
    start = int.from_bytes(parameters[17:20], "big")
    # Korg uses all-ones for an unset start position in most velocity layers.
    if start == 0xFFFFFF:
        start = 0
    if not 0 <= start < frames:
        raise ValueError("KSF sample start is outside PCM data")
    if attributes & 0x40 or not attributes & 0x80:
        raise ValueError("Reverse or looped KSF needs explicit mapping support")
    return samples, rate, dict(start=start, frames=frames, attributes=attributes,
                               name=content.get("NAME", parameters[:16]).rstrip(b"\0").decode("ascii"))


def convert(source, output):
    families = [("Piano in 162 PU+", "close", 0, 63),
                ("Piano in 162-PD Close", "pedal", 64, 127)]
    output.mkdir(parents=True, exist_ok=True)
    lines = ["// Piano in 162: private custom mapping of Purgatory Creek's Korg edition.",
             "// Five equal-width velocity bands are our mapping, not recovered PCG settings.",
             "// No added pedal events; CC64 selects original pedal-on/off recordings.",
             "<control> default_path=samples/", "<global> ampeg_release=0.25 amp_veltrack=100"]
    provenance = []
    for family, label, cc_min, cc_max in families:
        directory = source/"Piano162"/family
        for number, low, high, dynamic in LAYERS:
            left_map = mappings(directory/f"PIANO{number:03}.KMP")
            right_map = mappings(directory/f"PIANO{number+1:03}.KMP")
            if set(left_map) != set(range(21, 109)) or left_map.keys() != right_map.keys():
                raise ValueError("Incomplete 88-key stereo layer")
            lines.append(f"<group> lovel={low} hivel={high} locc64={cc_min} hicc64={cc_max}")
            for key in sorted(left_map):
                left, rate, lm = read_ksf(left_map[key]["path"])
                right, rr, rm = read_ksf(right_map[key]["path"])
                if rate != rr or len(left) != len(right) or lm["start"] != rm["start"]:
                    raise ValueError("Mismatched stereo sample pair")
                filename = f"{label}-{dynamic}-{key:03}.wav"
                path = output/"samples"/filename
                path.parent.mkdir(exist_ok=True)
                stereo = np.column_stack((left, right))
                sf.write(path, stereo, rate, subtype="PCM_16")
                check, check_rate = sf.read(path, dtype="int16", always_2d=True)
                if check_rate != rate or not np.array_equal(check, stereo):
                    raise ValueError("PCM conversion verification failed")
                lines.append(f"<region> sample={filename} key={key} offset={lm['start']} loop_mode=no_loop")
                provenance.append(dict(file=str(path.relative_to(output)), sha256=sha256(path),
                                       left=str(left_map[key]["path"].relative_to(source)),
                                       right=str(right_map[key]["path"].relative_to(source)),
                                       left_name=lm["name"], right_name=rm["name"],
                                       frames=len(left), rate=rate, start=lm["start"]))
    sfz = output/"PianoIn162-Close-Custom.sfz"
    sfz.write_text("\n".join(lines)+"\n")
    manifest = dict(edition="Ivy Audio Piano in 162, Purgatory Creek Korg edition",
                    instrument=str(sfz), sfz_sha256=sha256(sfz), samples=provenance,
                    velocity_bands=[dict(layer=label, low=low, high=high) for _, low, high, label in LAYERS],
                    sample_format="44.1 kHz 16-bit stereo, lossless recombination of KSF PCM",
                    differences=["One recorded variant per note/layer; no round robin in this edition.",
                                 "Custom equal-width velocity bands and 250 ms release, not original SFZ/PCG behavior.",
                                 "Full-duration samples played without loops; KSF start offsets retained.",
                                 "KMP gain/pan/filter and PCG synthesis settings are not applied.",
                                 "Close pedal-up and pedal-down samples available; ambient samples retained in original archive."])
    (output/"manifest.json").write_text(json.dumps(manifest, indent=2)+"\n")
    return sfz, manifest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="Extracted Purgatory Creek package directory")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    sfz, manifest = convert(args.source.resolve(), args.output.resolve())
    print(f"Verified {len(manifest['samples'])} stereo PCM samples; SFZ: {sfz}")


if __name__ == "__main__":
    main()
