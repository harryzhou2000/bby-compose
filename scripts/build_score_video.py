"""Engrave and film a two-staff LilyPond score against its rendered piano track."""

import argparse
from bisect import bisect_right
from dataclasses import dataclass
from itertools import groupby
from math import ceil, isfinite
from pathlib import Path
import subprocess
import tempfile

import mido
import numpy as np
from PIL import Image, ImageDraw, ImageFont
import pymupdf
import soundfile as sf

from bby_compose.cli import ROOT, run, tool
from bby_compose.score_sync import Performance, System, systems


SOURCE = ROOT / "compose/bby_a1_signal/bby_a1_signal.ly"
MIDI = ROOT / "build/bby_a1_signal/signal-performance.midi"
AUDIO = ROOT / "build/audio/bby_a1-signal-and-answer.wav"
VIDEO = ROOT / "build/video"
# Quarter positions, including the two pickup Gs of I on beat four.
SECTIONS = [(0, "Scintillante"), (32, "Fanfara"), (71, "I.  Yamato"),
            (196, "Interludio"), (244, "II.  Con moto"), (388, "Scarlet Scarf"),
            (444, "III.  Onde"), (572, "Sviluppo"), (764, "IV.  Ritorno")]
WIDTH, HEIGHT = 1920, 1080
PAPER = "#fcfaf4"
INK = "#162f35"
MUTED = "#536c70"
TEAL = "#006e70"
COPPER = "#b95026"
RULE = "#c5ceca"


def engrave(source, midi, folder):
    wrapper = Path(__file__).with_name("score_cursor.ily").read_text()
    filename = source.resolve().as_posix().replace('"', r'\"')
    (folder / "cursor.ly").write_text('\\version "2.26.0"\n' +
                                      wrapper.replace("@SCORE@", filename))
    log = folder / "cursor.lilypond.log"
    try:
        run([tool("lilypond"), "-dno-point-and-click", "-I", source.parent,
             "-o", folder / "cursor", folder / "cursor.ly"], log)
    except ValueError as exc:
        # Keep the diagnostic available after the temporary PDF is removed.
        raise ValueError(f"Could not engrave {source}\n{log.read_text()[-2000:]}") from exc
    written = Performance(mido.MidiFile(folder / "cursor.midi"))
    performance = Performance(mido.MidiFile(midi)) if midi else written
    performance.check_score(written)
    with pymupdf.open(folder / "cursor.pdf") as pdf:
        lines = systems(pdf, performance)
        rows = []
        for page, group in groupby(lines, key=lambda s: s.page):
            rows.extend(crop_systems(pdf[page], list(group)))
    print(f"Matched {sum(performance.attacks.values())} attacks at "
          f"{len(performance.onsets)} times on {len(rows)} systems.", flush=True)
    return performance, rows


@dataclass
class Row:
    score: System
    mask: Image.Image
    scale: float
    origin: float
    top: int
    bottom: int

    def x(self, value):
        return round(self.origin + value * self.scale)


def crop_systems(page, lines):
    """Split at whitespace between grand staves, retaining ledger lines and dynamics."""
    dpi_scale = 4
    pix = page.get_pixmap(matrix=pymupdf.Matrix(dpi_scale, dpi_scale), colorspace=pymupdf.csGRAY)
    image = np.frombuffer(pix.samples, dtype=np.uint8).reshape(pix.height, pix.width)
    blank = image.min(axis=1) == 255
    cuts = [0]
    for first, second in zip(lines, lines[1:]):
        a, b = round(first.bottom * dpi_scale), round(second.top * dpi_scale)
        edges = np.flatnonzero(np.diff(np.r_[False, blank[a:b], False])).reshape(-1, 2)
        if not len(edges):
            raise ValueError(f"Cannot separate systems on page {page.number + 1}")
        start, stop = max(edges, key=lambda pair: pair[1] - pair[0])
        cuts.append(a + (start + stop) // 2)
    cuts.append(len(image))
    for line, a, b in zip(lines, cuts, cuts[1:]):
        strip = Image.fromarray(255 - image[a:b])
        x0, y0, x1, y1 = strip.getbbox()
        ratio = min(1756 / (x1-x0), 395 / (y1-y0))
        size = round((x1-x0)*ratio), round((y1-y0)*ratio)
        mask = strip.crop((x0, y0, x1, y1)).resize(size, Image.Resampling.LANCZOS)
        origin = (WIDTH - size[0]) // 2 - x0 * ratio
        top = round((line.top * dpi_scale - a - y0) * ratio)
        bottom = round((line.bottom * dpi_scale - a - y0) * ratio)
        yield Row(line, mask, dpi_scale * ratio, origin, top, bottom)


def timecode(t):
    return f"{int(t)//60}:{int(t)%60:02d}"


def font(name, size):
    path = subprocess.check_output(["fc-match", "-f", "%{file}", name], text=True)
    return ImageFont.truetype(path, size)


class Film:
    """Replace only the finished row at each turn so the next entry stays put."""

    def __init__(self, clock, rows, length, sections, title, credit):
        self.clock, self.rows, self.length, self.sections = clock, rows, length, sections
        self.starts = [r.score.start for r in rows]
        self.times = [clock.seconds(q) for q, _ in sections]
        self.heading = Image.new("RGB", (WIDTH, HEIGHT), PAPER)
        draw = ImageDraw.Draw(self.heading)
        draw.text((82, 57), title, INK, font("Liberation Serif", 57), anchor="lm")
        draw.text((84, 104), credit, MUTED, font("Lato", 23), anchor="lm")
        for y in (139, 986):
            draw.line((82, y, 1838, y), RULE, 2)
        self.italic = font("Liberation Serif:style=Italic", 48)
        self.sans = font("Lato:style=Bold", 26)
        self.mono = font("DejaVu Sans Mono", 24)
        self.last = None

    def page(self, index, section, bar, bpm, second):
        frame = self.heading.copy()
        draw = ImageDraw.Draw(frame)
        draw.text((1664, 77), self.sections[section][1], TEAL, self.italic, anchor="rm")
        draw.line((1699, 53, 1699, 99), RULE, 2)
        draw.ellipse((1730, 80, 1747, 92), INK)
        draw.line((1746, 58, 1746, 86), INK, 3)
        draw.text((1760, 77), f"= {bpm}", INK, self.sans, anchor="lm")
        # Keep the preceding row as context during the last system.
        other = index + 1 if index + 1 < len(self.rows) else index - 1
        for i in (other, index):
            if i < 0:
                continue
            row = self.rows[i]
            w, h = row.mask.size
            x, y = (WIDTH-w)//2, 351 + 421*(i % 2) - h//2
            if i == index:
                self.top, self.bottom = y + row.top - 10, y + row.bottom + 10
                j = bar - row.score.start // 4 - 1
                left, right = map(row.x, row.score.bars[j:j+2])
                draw.rounded_rectangle((left, self.top, right, self.bottom), 7, "#e5f1ed")
            frame.paste("#101f25" if i == index else "#66777b", (x, y, x+w, y+h), row.mask)
        draw.text((82, 1031), "BAR", TEAL, self.sans, anchor="lm")
        draw.text((153, 1031), f"{bar:03} / {int(self.clock.end)//4}", INK, self.mono, anchor="lm")
        draw.text((1838, 1031), f"{timecode(second)} / {timecode(self.length)}",
                  INK, self.mono, anchor="rm")
        return frame

    def frame(self, t):
        beat, bpm = self.clock.at(t)
        index = bisect_right(self.starts, beat)-1
        section = bisect_right(self.times, t)-1
        bar = min(int(beat)//4+1, int(self.clock.end)//4)
        key = (index, section, bar, bpm, int(t))
        if self.last != key:
            self.background = self.page(*key)
            self.last = key
        image = self.background.copy()
        draw = ImageDraw.Draw(image, "RGBA")
        row = self.rows[index]
        x = row.x(row.score.cursor(beat))
        if beat < self.clock.end:
            y, bottom = self.top, self.bottom
            draw.rectangle((x-10, y, x+10, bottom), (243, 145, 58, 62))
            draw.line((x, y, x, bottom), (188, 69, 24, 211), 4)
            draw.polygon([(x-10, y-9), (x+10, y-9), (x, y+4)], COPPER)
        def pos(s):
            return 344 + round(1255*s/self.length)

        draw.line((344, 1031, 1599, 1031), RULE, 6)
        draw.line((344, 1031, pos(t), 1031), TEAL, 6)
        for boundary in self.times[1:]:
            draw.line((pos(boundary), 1026, pos(boundary), 1036), PAPER, 5)
        draw.ellipse((pos(t)-8, 1023, pos(t)+8, 1039), COPPER)
        return image


def chapter_file(film, start, stop, path):
    """MP4 chapters use clip-relative time, the on-screen clock remains absolute."""
    data = [";FFMETADATA1"]
    for i, (a, b) in enumerate(zip(film.times, film.times[1:] + [film.length])):
        a, b = round(1000*(max(start, a)-start)), round(1000*(min(stop, b)-start))
        if b > a:
            data.extend(["[CHAPTER]", "TIMEBASE=1/1000", f"START={a}", f"END={b}",
                         "title=" + film.sections[i][1]])
    path.write_text("\n".join(data) + "\n")


def encode(film, args, start, stop, folder):
    metadata = folder / "chapters.txt"
    chapter_file(film, start, stop, metadata)
    temporary = folder / "film.mp4"
    command = ["ffmpeg", "-hide_banner", "-loglevel", "error", "-nostdin",
               "-f", "rawvideo", "-pix_fmt", "rgb24", "-video_size", "1920x1080",
               "-framerate", str(args.fps), "-i", "pipe:0",
               "-ss", str(start), "-i", str(args.audio), "-f", "ffmetadata", "-i", str(metadata),
               "-map", "0:v", "-map", "1:a:0", "-map_chapters", "2", "-t", str(stop-start),
               "-vf", f"scale=-2:{args.height}:out_color_matrix=bt709,format=yuv420p",
               "-colorspace", "bt709", "-c:v", "libx264", "-threads", "8", "-preset", "veryfast",
               "-crf", "16", "-c:a", "aac", "-b:a", "256k", "-movflags", "+faststart",
               "-metadata", "title=" + args.title, str(temporary)]
    with subprocess.Popen(command, stdin=subprocess.PIPE) as ffmpeg:
        for n in range(ceil((stop-start)*args.fps)):
            t = start + n/args.fps
            ffmpeg.stdin.write(film.frame(film.clock.frame_time(t, args.fps)).tobytes())
            if n % (30*args.fps) == 0:
                print(f"Rendering {timecode(t)} / {timecode(stop)}", flush=True)
    if ffmpeg.returncode:
        raise RuntimeError(f"FFmpeg exited with {ffmpeg.returncode}")
    return temporary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--score", type=Path, help="LilyPond source with both layout and MIDI")
    parser.add_argument("--midi", type=Path, help="Synchronized performance MIDI")
    parser.add_argument("--audio", type=Path, help="WAV starting at score time zero")
    parser.add_argument("--title")
    parser.add_argument("--credit")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--height", type=int, choices=[720, 1080], default=1080)
    parser.add_argument("--fps", type=int, choices=[24, 30, 60], default=30)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--still", type=float, help="Write a PNG at this score time in seconds")
    mode.add_argument("--start", type=float, default=0, help="Clip start in seconds")
    parser.add_argument("--duration", type=float, help="Clip length in seconds")
    args = parser.parse_args()
    if args.score and not args.audio:
        parser.error("Supply --audio with a custom --score")
    if args.still is not None and args.duration is not None:
        parser.error("--duration cannot be used with --still")
    signal = args.score is None
    source = (args.score or SOURCE).resolve()
    args.audio = args.audio or AUDIO
    args.title = args.title or ("Signal and Answer" if signal else source.stem)
    credit = args.credit or ("Themes by Hiroshi Miyagawa   ·   BBY A1 piano arrangement" if signal else "")
    midi = args.midi or (MIDI if signal else None)
    for path in (source, args.audio, midi):
        if path and not path.is_file():
            parser.error(f"Missing {path}. Render the score and audio first.")
    length = sf.info(args.audio).duration
    start = args.still if args.still is not None else args.start
    if not 0 <= start < length or (args.duration is not None and
                                  (not isfinite(args.duration) or args.duration <= 0)):
        parser.error("Choose a time inside the audio and a positive duration")
    stop = min(length, start + args.duration) if args.duration else length
    suffix = ".png" if args.still is not None else ".mp4"
    tag = f"-{start:g}" if args.still is not None else "-clip" if start or args.duration else ""
    out = args.output or VIDEO / f"{source.stem}{tag}{suffix}"
    if out.suffix.lower() != suffix:
        parser.error(f"Expected a {suffix} output path")
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out.parent) as tmp:
        folder = Path(tmp).resolve()
        performance, rows = engrave(source, midi, folder)
        tail = length - performance.seconds(performance.end)
        if not -.05 <= tail <= 10:
            parser.error(f"Audio ends {tail:+.3f} s from the MIDI end. Check the take and tempo map.")
        sections = SECTIONS if signal else [(0, "")]
        film = Film(performance, rows, length, sections, args.title, credit)
        if args.still is not None:
            image = film.frame(start)
            if args.height != HEIGHT:
                image = image.resize((1280, 720), Image.Resampling.LANCZOS)
            result = folder / "frame.png"
            image.save(result)
        else:
            result = encode(film, args, start, stop, folder)
        result.replace(out)
    print(f"Wrote {out} ({out.stat().st_size / 1e6:.1f} MB)")


if __name__ == "__main__":
    main()
