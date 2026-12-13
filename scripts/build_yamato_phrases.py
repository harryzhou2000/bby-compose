"""Build a local, self-contained comparison of the complete song in C minor."""

import base64
from bisect import bisect_right
import json
from pathlib import Path
import subprocess
import tempfile

import mido

from bby_compose.cli import events
from bby_compose.yamato import PHRASES, SECOND_STATEMENT, compare, onde_pitch, passages, return_melody


ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / "build/bby_a1_signal"
EAR = ROOT / "build/yamato-ear"
TAKES = [("Signal I", "song", 18), ("Signal II", "song", 62),
         ("Signal III", "song", 112), ("Sunset", "sunset", None),
         ("Yamato Sorrow", "sorrow", None)]


def clock(midi):
    """Integrate the file's tempo map, including partial bars and rallentandi."""
    starts, times, tempos = [0], [0], [500000]
    tick = 0
    for msg in mido.merge_tracks(midi.tracks):
        tick += msg.time
        if msg.type == "set_tempo":
            beat = tick / midi.ticks_per_beat
            times.append(times[-1] + (beat - starts[-1]) * tempos[-1] / 1e6)
            starts.append(beat)
            tempos.append(msg.tempo)

    def seconds(beat):
        i = bisect_right(starts, beat) - 1
        return round(times[i] + (beat - starts[i]) * tempos[i] / 1e6, 5)

    return seconds


def tracks():
    midis = {part: mido.MidiFile(WORK / f"{name}.midi")
             for part, name in (("song", "tv"), ("sunset", "sunset"), ("sorrow", "sorrow"))}
    lines = compare(midis)
    piano = mido.MidiFile(WORK / "signal-performance.midi")
    attacks = {(t / 48, k) for _, t, k, _, _ in events(piano)}
    rows = []
    for label, part, pickup in TAKES:
        offset = (pickup - 10) * 4 - 1 if pickup else 0
        shift = (24 if pickup == 18 else 12) if pickup else 0
        seconds = clock(piano if pickup else midis[part])
        line = {t + offset: k + shift for t, k, _ in lines[part]}
        if pickup == 62:
            for (bar, pos), (key, _) in SECOND_STATEMENT.items():
                line[(bar - 1) * 4 + pos / 48] = key
        elif pickup == 112:
            line = {t + offset: onde_pitch(i, k) for i, (t, k, _) in enumerate(lines[part])}
        if pickup and not set(line.items()) <= attacks:
            raise ValueError(f"Missing piano attacks in {label}. Rebuild Signal and Answer.")
        spans = {}
        for title, start, end in passages(part):
            a, b = start + offset, end + offset
            notes = [[seconds(t), k] for t, k in sorted(line.items()) if a <= t < b]
            spans[title] = dict(start=seconds(a), end=seconds(b), notes=notes)
        rows.append(dict(label=label, part=part, spans=spans))
    # A1 spreads the last two sentences over eight bars plus the tonic.
    # Use the recorded attacks and the piano clock to keep each note clickable.
    seconds = clock(piano)
    spans = {}
    for title, beat, key in return_melody(lines["song"]):
        if (beat, key) not in attacks:
            raise ValueError(f"Missing IV attack at beat {beat}")
        span = spans.setdefault(title, dict(start=seconds(beat), notes=[]))
        span["notes"].append([seconds(beat), key])
    rise, call = spans.values()
    rise["end"] = call["start"]
    call["end"] = seconds(240 * 4)  # Release before the five final Cs.
    rows.append(dict(label="Signal IV", part="song", spans=spans))
    return rows


def embed(source, transpose=False):
    # Slow down by two semitones, then restore the original tempo. Apply this
    # to the local listening copy only. The source WAVs and scores stay in D.
    filters = []
    if transpose:
        rate = round(44100 * 2 ** (-2 / 12))
        filters = ["-af", f"aresample=44100,asetrate={rate},aresample=44100,atempo={44100/rate}"]
    with tempfile.TemporaryDirectory() as folder:
        dest = Path(folder) / "take.mp3"
        subprocess.run(["ffmpeg", "-nostdin", "-v", "error", "-i", source, *filters,
                        "-b:a", "160k", dest], check=True)
        return "data:audio/mpeg;base64," + base64.b64encode(dest.read_bytes()).decode()


def main():
    rows = tracks()
    files = {"song": embed(ROOT / "build/audio/bby_a1-signal-and-answer.wav"),
             "sunset": embed(EAR / "sources/a.wav", True),
             "sorrow": embed(EAR / "sources/b.wav", True)}
    payload = dict(rows=rows, titles=[row[0] for row in PHRASES[:-1]], files=files)
    template = (ROOT / "notes/yamato-phrases.template.html").read_text()
    dest = EAR / "melodies/phrases.html"
    dest.parent.mkdir(exist_ok=True, parents=True)
    dest.write_text(template.replace("/* MUSIC */", json.dumps(payload)))
    print(f"Wrote {dest} ({dest.stat().st_size/1e6:.1f} MB)")


if __name__ == "__main__":
    main()
