"""Production rendering through LMMS's native song engine and SFZ adapter."""
from pathlib import Path
import argparse
import hashlib
import json
import math
import os
import re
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
        # An existing adapter may already own the targets of CC automation.
        state = instrument_track.find("instrument[@name='bbysfizz']/bbysfizz")
        for previous in list(instrument_track.findall("instrument")):
            instrument_track.remove(previous)
        plugin = ET.SubElement(instrument_track, "instrument", name="bbysfizz")
        if state is None:
            state = ET.Element("bbysfizz")
        state.set("file", str(instrument.resolve()))
        plugin.append(state)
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


def render_command(work, project, raw, rate):
    """Export one native project with isolated LMMS settings and a float WAV."""
    config = work / "lmmsrc.xml"
    data = ROOT / ".tools/lmms-root/usr/share/lmms"
    config.write_text(f'<lmms><paths artwork="{data}/themes/default/" '
                      f'factorysamples="{data}/samples/" factorypresets="{data}/presets/" '
                      f'workingdir="{work}/"/><mixer audiodev="Dummy" mididev="Dummy" '
                      'framesperaudiobuffer="512"/></lmms>\n')
    return [str(ROOT / ".tools/lmms-app/lmms"), "-c", str(config), "render", str(project),
            "-o", str(raw), "-s", str(rate), "-a", "-i", "sincbest", "-x", "1"]


def finish(raw, output, peak_db=-1.0):
    """Write a globally scaled 24-bit master without compression or limiting."""
    audio, rate = sf.read(raw, dtype="float32", always_2d=True)
    if audio.shape[1] != 2 or not len(audio) or not np.isfinite(audio).all():
        raise ValueError("Invalid production render")
    peak = float(np.max(np.abs(audio)))
    if peak < 1e-7:
        raise ValueError("Production render is silent")
    # Retain release through 80 dB below the peak, then half a second. Old
    # sample-library noise must not turn into tens of seconds of empty tail.
    audible = np.flatnonzero(np.max(np.abs(audio), axis=1) > peak*1e-4)
    last = min(len(audio), int(audible[-1])+1+int(.5*rate))
    audio = audio[:last]
    gain = 10**(peak_db/20)/peak
    audio *= gain
    output.parent.mkdir(parents=True, exist_ok=True)
    sf.write(output, audio, rate, subtype="PCM_24")
    return dict(sample_rate=rate, channels=2, duration_seconds=len(audio)/rate,
                raw_duration_seconds=sf.info(raw).duration, raw_peak=peak,
                master_gain_db=20*math.log10(gain), peak_dbfs=peak_db,
                tail_trim_db_below_peak=80,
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
    source_submodule = ROOT / "BBY_A"
    for destination in (work.resolve(), args.output.resolve()):
        if destination.is_relative_to(source_submodule.resolve()):
            parser.error("Production files must stay outside the BBY_A source submodule")
    if not instrument.is_file():
        parser.error(f"SFZ instrument not found: {instrument}")
    project = work / "project.mmp"
    report = prepare(source, instrument, project)
    report.update(engine="LMMS 1.2.2 native song renderer + BBY SFZ adapter + sfizz 1.2.3",
                  voices_per_track=512, sample_quality=10, freewheeling=True)
    instrument_manifest = instrument.parent / "manifest.json"
    if instrument_manifest.is_file():
        description = json.loads(instrument_manifest.read_text())
        report["instrument_manifest"] = str(instrument_manifest)
        report["instrument_manifest_sha256"] = sha256(instrument_manifest)
        report["instrument_edition"] = description.get("edition")
        report["instrument_differences"] = description.get("differences", [])
        if "settings" in description:
            report["instrument_profile"] = description.get("profile")
            report["instrument_settings"] = description["settings"]
    manifest = args.output.with_suffix(".render.json")
    if args.prepare_only:
        print(json.dumps(report, indent=2))
        return
    executable = ROOT / ".tools/lmms-app/lmms"
    if not executable.is_file():
        parser.error("Project-local LMMS missing; run scripts/bootstrap_lmms.py")
    raw = work / "raw-float.wav"
    command = render_command(work, project, raw, args.rate)
    report["command"] = command
    report["lmms_binary_sha256"] = sha256(executable)
    report["adapter_sha256"] = sha256(ROOT / ".tools/lmms-plugin-dir/libbbysfizz.so")
    report["sfizz_binary_sha256"] = sha256(ROOT / ".tools/sfizz/lib/libsfizz.so")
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
    stats = re.findall(r"BBY SFZ events: track=(.*?); note_on=(\d+); note_off=(\d+); rendered_frames=(\d+); active_voices=(\d+)", text)
    report["native_events"] = [dict(track=n, note_on=int(on), note_off=int(off),
                                    rendered_frames=int(frames), active_voices=int(voices))
                               for n, on, off, frames, voices in stats]
    expected_notes = {t["name"]: len(t["notes"]) for t in extract(source)["tracks"]}
    if len(stats) != len(report["active_tracks"]) or any(
            expected_notes.get(name) != int(on) or int(on) != int(off)
            for name, on, off, _, _ in stats):
        raise SystemExit(f"Native LMMS note counts differ from source; see {log}")
    report["unsupported_opcodes"] = re.findall(r"BBY SFZ unsupported opcodes: (.*)", text)
    report["render_wall_seconds"] = time.monotonic()-started
    report["log"] = str(log)
    report["raw_audio"] = str(raw)
    with sf.SoundFile(raw) as stream:
        stream.seek(max(0, len(stream)-args.rate))
        ending = stream.read(dtype="float32", always_2d=True)
    report["raw_final_second_peak_dbfs"] = 20*math.log10(max(float(np.max(np.abs(ending))), 1e-12))
    if report["raw_final_second_peak_dbfs"] > -60:
        raise SystemExit(f"Render ended with audible sound; extend the native project tail and rerender: {log}")
    if sha256(source) != report["source_sha256"]:
        raise SystemExit("Canonical source changed during render")
    # Accept the raw render before writing a delivery master. Failed tail or
    # source checks must not leave an apparently finished WAV at the output.
    report.update(finish(raw, args.output))
    manifest.parent.mkdir(parents=True, exist_ok=True)
    manifest.write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
