"""Check the finished Signal and Answer MP4 against the current score and WAV."""

import argparse
from bisect import bisect_right
from fractions import Fraction
import json
from pathlib import Path
import subprocess
import tempfile

import mido
import numpy as np
import soundfile as sf

from build_score_video import AUDIO, MIDI, SECTIONS, SOURCE, VIDEO, WIDTH, engrave


def check_container(movie, clock, length):
    info = json.loads(subprocess.check_output([
        "ffprobe", "-v", "error", "-show_streams", "-show_chapters", "-of", "json", movie]))
    video = next(s for s in info["streams"] if s["codec_type"] == "video")
    audio = next(s for s in info["streams"] if s["codec_type"] == "audio")
    fps = float(Fraction(video["avg_frame_rate"]))
    for stream in (video, audio):
        if abs(float(stream["start_time"])) > .001 or abs(float(stream["duration"]) - length) > 1/fps:
            raise ValueError(f"Check {stream['codec_type']} start time and duration")
    chapters = info["chapters"]
    for ch, (beat, title) in zip(chapters, SECTIONS, strict=True):
        if ch["tags"]["title"] != title or abs(float(ch["start_time"]) - clock.seconds(beat)) > .001:
            raise ValueError(f"Check the chapter at {title}")
    print(f"{video['width']} × {video['height']}, {fps:g} fps, {len(chapters)} chapters")
    return fps


def check_audio(movie):
    # Correlate two-second excerpts with the lossless master to catch drift
    # even when the container reports matching durations.
    with sf.SoundFile(AUDIO) as wav:
        rate = wav.samplerate
        starts = [1, *range(16, int(wav.frames / rate)-6, 30), int(wav.frames / rate)-6]
        lags = []
        for start in starts:
            wav.seek(start * rate)
            ref = wav.read(rate * 2, always_2d=True).mean(axis=1)
            raw = subprocess.check_output([
                "ffmpeg", "-v", "error", "-nostdin", "-ss", str(start), "-i", movie, "-t", "2",
                "-map", "0:a:0", "-ac", "1", "-ar", str(rate), "-f", "f32le", "-"])
            take = np.frombuffer(raw, dtype="<f4")
            if len(ref) != len(take):
                raise ValueError(f"Audio truncated near {start} s")
            match = np.fft.irfft(np.fft.rfft(ref) * np.conj(np.fft.rfft(take)))
            lag = int(np.argmax(match))
            lag = min(lag, len(ref) - lag)
            energy = np.sqrt(np.sum(ref**2) * np.sum(take**2))
            if not energy or match.max() < .98 * energy or lag > 1:
                raise ValueError(f"Audio mismatch near {start} s, offset {lag} samples")
            lags.append(lag)
    print(f"Audio aligned at {len(lags)} points, maximum offset {max(lags)} samples")


def check_cursor(movie, rows, fps):
    # Integrate mido's own playback times independently of the animation clock.
    midi = mido.MidiFile(MIDI)
    starts = [r.score.start for r in rows]
    tick = seconds = 0
    expected = {}
    for msg, delta in zip(midi, mido.merge_tracks(midi.tracks), strict=True):
        seconds += msg.time
        tick += delta.time
        if msg.type == "note_on" and msg.velocity:
            beat = tick / midi.ticks_per_beat
            index = bisect_right(starts, beat) - 1
            row = rows[index]
            x = row.x(row.score.positions[row.score.beats.index(beat)])
            frame = int(seconds * fps + 1e-7)
            if expected.setdefault(frame, (index, x)) != (index, x):
                raise ValueError(f"Multiple attacks in frame {frame}. Use a higher frame rate.")

    # The copper cursor is the only warm vertical in the two music rows.
    # Decode just the red chroma plane at quarter resolution.
    command = ["ffmpeg", "-v", "error", "-xerror", "-nostdin", "-i", movie, "-map", "0:v:0",
               "-vf", "scale=960:540:flags=area,format=yuv420p,extractplanes=v",
               "-pix_fmt", "gray", "-f", "rawvideo", "-"]
    errors = []
    with subprocess.Popen(command, stdout=subprocess.PIPE) as decoder:
        for n, data in enumerate(iter(lambda: decoder.stdout.read(480*270), b"")):
            if n not in expected:
                continue
            index, x = expected[n]
            red = np.frombuffer(data, dtype=np.uint8).reshape(270, 480)[35:245]
            counts = (red > 142).reshape(2, 105, 480).sum(axis=1)
            half, column = np.unravel_index(counts.argmax(), counts.shape)
            error = abs((column + .5) * WIDTH / 480 - x)
            if half != index % 2 or error > 5 or counts.max() < 12:
                raise ValueError(f"Cursor off the score at {n/fps:.3f} s, system {index+1}")
            errors.append(error)
    if decoder.returncode or len(errors) != len(expected):
        raise ValueError("Video ended before the cursor check completed")
    print(f"Cursor aligned at {len(errors)} onsets, maximum deviation {max(errors):g} px at 1080p")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("movie", type=Path, nargs="?", default=VIDEO / f"{SOURCE.stem}.mp4")
    movie = parser.parse_args().movie
    with tempfile.TemporaryDirectory() as tmp:
        clock, rows = engrave(SOURCE, MIDI, Path(tmp))
    fps = check_container(movie, clock, sf.info(AUDIO).duration)
    check_audio(movie)
    check_cursor(movie, rows, fps)


if __name__ == "__main__":
    main()
