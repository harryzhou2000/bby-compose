"""Production rendering through LMMS's native song engine and SFZ adapter."""
from pathlib import Path
import argparse
import hashlib
import json
import math
import os
import subprocess
import time
import xml.etree.ElementTree as ET
import zlib

import numpy as np
import soundfile as sf

from .lmms import extract

ROOT = Path(__file__).resolve().parents[2]


def sha256(path):
    h = hashlib.sha256()
    with Path(path).open("rb") as stream:
        for block in iter(lambda: stream.read(4*1024*1024), b""):
            h.update(block)
    return h.hexdigest()


def prepare(source, instrument, destination):
    """Change instruments in a disposable copy; leave note and control data native."""
    raw = source.read_bytes()
    root = ET.fromstring(zlib.decompress(raw[4:]) if source.suffix == ".mmpz" else raw)
    container = root.find("song/trackcontainer")
    active = []
    removed = []
    for track in list(container.findall("track")):
        if track.get("type") != "0":
            continue
        has_notes = any(p.get("muted", "0") == "0" and p.findall("note")
                        for p in track.findall("pattern"))
        if track.get("muted", "0") != "0" or not has_notes:
            removed.append(track.get("name"))
            container.remove(track)
            continue
        instrument_track = track.find("instrumenttrack")
        for previous in list(instrument_track.findall("instrument")):
            instrument_track.remove(previous)
        plugin = ET.SubElement(instrument_track, "instrument", name="bbysfizz")
        ET.SubElement(plugin, "bbysfizz", file=str(instrument.resolve()))
        active.append(track.get("name"))
    ET.indent(root)
    destination.parent.mkdir(parents=True, exist_ok=True)
    ET.ElementTree(root).write(destination, encoding="utf-8", xml_declaration=True)
    original = extract(source)
    derived = extract(destination)
    for key in ("bpm", "master_volume", "time_signature", "tempo", "tracks"):
        if original.get(key) != derived.get(key):
            raise ValueError(f"Production copy changed musical data: {key}")
    return dict(active_tracks=active, excluded_tracks=removed,
                notes=sum(len(t["notes"]) for t in original["tracks"]),
                source_sha256=sha256(source), project_sha256=sha256(destination),
                source=str(source), project=str(destination), sfz=str(instrument.resolve()),
                sfz_sha256=sha256(instrument), musical_data_verified=True)


def environment(work):
    env = os.environ.copy()
    prefix = ROOT / ".tools/lmms-root"
    env["QT_QPA_PLATFORM"] = "offscreen"
    env["LMMS_DATA_DIR"] = str(prefix / "usr/share/lmms")
    env["LMMS_PLUGIN_DIR"] = str(ROOT / ".tools/lmms-plugin-dir")
    env["LD_LIBRARY_PATH"] = ":".join([str(ROOT / ".tools/sfizz/lib"),
        str(prefix / "usr/lib/x86_64-linux-gnu"), env.get("LD_LIBRARY_PATH", "")])
    env["XDG_CACHE_HOME"] = str(work / "cache")
    env["XDG_CONFIG_HOME"] = str(work / "config")
    runtime = work / "runtime"
    runtime.mkdir(exist_ok=True, mode=0o700)
    env["XDG_RUNTIME_DIR"] = str(runtime)
    return env


def finish(raw, output, peak_db=-1.0):
    """Write a globally scaled 24-bit master without compression or limiting."""
    audio, rate = sf.read(raw, dtype="float32", always_2d=True)
    if audio.shape[1] != 2 or not len(audio) or not np.isfinite(audio).all():
        raise ValueError("Invalid production render")
    peak = float(np.max(np.abs(audio)))
    if peak < 1e-7:
        raise ValueError("Production render is silent")
    # Retain release tail through -100 dBFS and another half-second of silence.
    audible = np.flatnonzero(np.max(np.abs(audio), axis=1) > 1e-5)
    last = min(len(audio), int(audible[-1])+1+int(.5*rate))
    audio = audio[:last]
    gain = 10**(peak_db/20)/peak
    audio *= gain
    output.parent.mkdir(parents=True, exist_ok=True)
    sf.write(output, audio, rate, subtype="PCM_24")
    return dict(sample_rate=rate, channels=2, duration_seconds=len(audio)/rate,
                raw_duration_seconds=sf.info(raw).duration, raw_peak=peak,
                master_gain_db=20*math.log10(gain), peak_dbfs=peak_db,
                rms_dbfs=20*math.log10(float(np.sqrt(np.mean(audio.astype(np.float64)**2)))),
                mastering="constant peak gain only; no compressor, limiter, added reverb or chorus",
                audio_sha256=sha256(output))


def main():
    parser = argparse.ArgumentParser(description="Render native LMMS piano project with Piano in 162")
    parser.add_argument("source", type=Path)
    parser.add_argument("--sfz", type=Path, required=True)
    parser.add_argument("-o", "--output", type=Path, required=True)
    parser.add_argument("--rate", type=int, default=48000)
    parser.add_argument("--prepare-only", action="store_true")
    args = parser.parse_args()
    work = ROOT / "build/production" / args.output.stem
    work.mkdir(parents=True, exist_ok=True)
    source = args.source.resolve()
    instrument = args.sfz.resolve()
    if not instrument.is_file():
        parser.error(f"SFZ instrument not found: {instrument}")
    project = work / "project.mmp"
    report = prepare(source, instrument, project)
    report.update(engine="LMMS 1.2.2 native song renderer + BBY SFZ adapter + sfizz 1.2.3",
                  voices_per_track=512, sample_quality=10, freewheeling=True)
    manifest = args.output.with_suffix(".render.json")
    if args.prepare_only:
        print(json.dumps(report, indent=2))
        return
    executable = ROOT / ".tools/lmms-app/lmms"
    if not executable.is_file():
        parser.error("Project-local LMMS missing; run scripts/bootstrap_lmms.py")
    config = work / "lmmsrc.xml"
    data = ROOT / ".tools/lmms-root/usr/share/lmms"
    config.write_text(f'<lmms><paths artwork="{data}/themes/default/" '
                      f'factorysamples="{data}/samples/" factorypresets="{data}/presets/" '
                      f'workingdir="{work}/"/><mixer audiodev="Dummy" mididev="Dummy" '
                      'framesperaudiobuffer="512"/></lmms>\n')
    raw = work / "raw-float.wav"
    command = [str(executable), "-c", str(config), "render", str(project),
               "-o", str(raw), "-s", str(args.rate), "-a", "-i", "sincbest", "-x", "1"]
    report["command"] = command
    log = work / "lmms.log"
    started = time.monotonic()
    with log.open("w") as stream:
        result = subprocess.run(command, stdout=stream, stderr=subprocess.STDOUT,
                                env=environment(work), timeout=3600)
    if result.returncode:
        raise SystemExit(f"LMMS exited {result.returncode}; see {log}")
    text = log.read_text(errors="replace")
    if text.count("BBY SFZ loaded:") != len(report["active_tracks"]):
        raise SystemExit(f"LMMS did not confirm all SFZ instruments loaded; see {log}")
    report.update(finish(raw, args.output))
    report["render_wall_seconds"] = time.monotonic()-started
    report["log"] = str(log)
    report["raw_audio"] = str(raw)
    if sha256(source) != report["source_sha256"]:
        raise SystemExit("Canonical source changed during render")
    manifest.parent.mkdir(parents=True, exist_ok=True)
    manifest.write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
