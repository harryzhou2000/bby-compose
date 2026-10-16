"""Calibrated Piano in 162 playback profiles using existing, unmodified samples."""
from pathlib import Path
import argparse
import json

from .production import sha256

# Map LMMS's ordinary velocity (~63) to an mf attack while preserving soft accents.
# Separate recorded hammer attacks are selected, rather than layered.
LAYERS = [("pianissimo", 12), ("piano", 30), ("mezzopiano", 46),
          ("mezzoforte", 66), ("forte", 108)]


def profile(source, destination, resonance=True, crossfade=False, gentle_attacks=False,
            max_layer="forte"):
    names = [name for name, _ in LAYERS]
    if max_layer not in names:
        raise ValueError(f"Unknown maximum sample dynamic: {max_layer}")
    layers = LAYERS[:names.index(max_layer)+1]
    data = json.loads((source/"manifest.json").read_text())
    samples = {(s["file"].split("/")[-1].split("-")[0],
                s["file"].split("/")[-1].split("-")[1],
                int(Path(s["file"]).stem.split("-")[-1])): s for s in data["samples"]}
    destination.mkdir(parents=True, exist_ok=True)
    lines = ["// Calibrated custom Piano in 162 profile; original samples unchanged.",
             "// Sampled pedal-down resonance blend; not a physical sympathetic-string model.",
             "<global> amp_veltrack=50 ampeg_release=0.65 xf_velcurve=power"]
    boundaries = [21, 38, 56, 87, 127][:len(layers)]
    boundaries[-1] = 127
    for i, (layer, center) in enumerate(layers):
        low = boundaries[i-1]+1 if i else 1
        high = boundaries[i]
        fade = ""
        if crossfade:
            low = layers[i-1][1] if i else 1
            high = layers[i+1][1] if i+1 < len(layers) else 127
            fade = (f" xfin_lovel={low} xfin_hivel={center}" if i else "")
            fade += (f" xfout_lovel={center} xfout_hivel={high}" if i+1 < len(layers) else "")
        for pedal, cc_low, cc_high in [("close", 0, 63), ("pedal", 64, 127)]:
            shaping = ""
            if gentle_attacks and layer in ("mezzoforte", "forte"):
                # sfizz's linear attack step describes a full 0-to-1 ramp.
                # Starting at 70/60 percent reaches unity in 50 ms with these
                # attack settings, reducing the hammer tip without filtering.
                start = 70 if layer == "mezzoforte" else 60
                attack = .05 / (1-start/100)
                shaping = f" ampeg_start={start} ampeg_attack={attack:.9f}"
            lines.append(f"<group> lovel={low} hivel={high}{fade} locc64={cc_low} hicc64={cc_high}{shaping}")
            for key in range(21, 109):
                sample = samples[(pedal, layer, key)]
                file = (source/sample["file"]).resolve().as_posix()
                lines.append(f"<region> sample={file} key={key} offset={sample['start']} loop_mode=no_loop")
        if resonance:
            # Low-level pedal-down recording supplies the real piano's ringing
            # spectrum. Skip its first 300 ms and fade it in to avoid doubling
            # the main hammer transient. Longer release adds a restrained bloom.
            lines.append(f"<group> lovel={low} hivel={high}{fade} locc64=0 hicc64=63 "
                         "volume=-18 ampeg_attack=0.08 ampeg_release=1.2")
            for key in range(21, 109):
                sample = samples[("pedal", layer, key)]
                offset = sample["start"] + round(.3*sample["rate"])
                file = (source/sample["file"]).resolve().as_posix()
                lines.append(f"<region> sample={file} key={key} offset={offset} loop_mode=no_loop "
                             f"group={1000+key} note_polyphony=4 off_mode=normal off_time=0.15")
    sfz = destination/"PianoIn162-Calibrated.sfz"
    sfz.write_text("\n".join(lines)+"\n")
    settings = dict(velocity_layer_centers=dict(layers), amp_veltrack=50,
                    maximum_sample_dynamic=max_layer,
                    velocity_band_upper_limits=boundaries if not crossfade else None,
                    crossfade="equal-power adjacent recorded dynamics" if crossfade else "disabled: one recorded attack per note",
                    release_seconds=.65,
                    gentle_attacks=dict(enabled=gentle_attacks, rise_seconds=.05,
                                        mezzoforte_start_percent=70, forte_start_percent=60,
                                        scope="main recorded attacks only; resonance unchanged"),
                    resonance=dict(enabled=resonance, source="same-pitch pedal-down recording",
                                   gain_db=-18, skip_seconds=.3, attack_seconds=.08,
                                   release_seconds=1.2,
                                   limitation="Recorded resonance blend, not a physical cross-string or repedaling model."))
    name = "calibrated-crossfade" if crossfade else "calibrated-single-attack"
    if gentle_attacks:
        name += "-gentle"
    if max_layer != "forte":
        name += f"-max-{max_layer}"
    result = dict(edition=data["edition"], profile=name, settings=settings,
                  source_manifest=str((source/"manifest.json").resolve()),
                  source_manifest_sha256=sha256(source/"manifest.json"), sfz_sha256=sha256(sfz),
                  differences=[s for s in data["differences"] if not s.startswith("Custom equal-width")]+[
                      "Recalibrated velocity layers; linear rather than squared velocity amplitude.",
                      "650 ms damping release; optional quiet pedal-down sampled resonance blend."])
    if gentle_attacks:
        result["differences"].append("MF/forte hammer tips attenuated, returning to full level over 50 ms; no added EQ.")
    if max_layer != "forte":
        result["differences"].append(f"Main and resonance samples capped at {max_layer}; higher velocities retain amplitude expression using that dynamic.")
    (destination/"manifest.json").write_text(json.dumps(result, indent=2)+"\n")
    return sfz, result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--dry", action="store_true")
    parser.add_argument("--crossfade", action="store_true", help="experimental blend of separate recorded attacks")
    parser.add_argument("--gentle-attacks", action="store_true", help="reduce mf/forte hammer tips, restoring full level within 50 ms")
    parser.add_argument("--max-layer", choices=[name for name, _ in LAYERS], default="forte",
                        help="highest recorded dynamic for main and resonance samples")
    args = parser.parse_args()
    sfz, _ = profile(args.source.resolve(), args.output.resolve(), resonance=not args.dry,
                     crossfade=args.crossfade, gentle_attacks=args.gentle_attacks,
                     max_layer=args.max_layer)
    print(sfz)


if __name__ == "__main__":
    main()
