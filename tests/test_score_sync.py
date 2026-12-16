"""Exercise playback timing without depending on the piano sample library."""

from fractions import Fraction
from importlib.util import find_spec
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from types import SimpleNamespace
import unittest
import wave

import mido

from bby_compose.cli import ROOT, tool
from bby_compose.score_sync import Performance, systems


def one_bar(ppq=384, pitch=60):
    midi = mido.MidiFile(ticks_per_beat=ppq)
    track = midi.add_track()
    track.extend([
        mido.Message("note_on", note=pitch),
        mido.Message("note_on", note=67),
        mido.Message("note_on", note=64, time=ppq // 3),
        mido.MetaMessage("set_tempo", tempo=750000, time=2 * ppq // 3),
        mido.Message("note_on", note=72, time=ppq),
        mido.MetaMessage("end_of_track", time=2 * ppq),
    ])
    return Performance(midi)


def mark(kind, beat, x, y):
    return {"uri": f"https://score.invalid/{kind}/{beat}", "from": (x-1, y-1, x+1, y+1)}


class ScoreSyncTests(unittest.TestCase):
    def test_clock_and_release(self):
        clock = one_bar()
        self.assertEqual(clock.at(.5), (1, 80))
        self.assertEqual(clock.seconds(2), 1.25)
        self.assertEqual(clock.at(1.25), (2, 80))
        self.assertEqual(clock.seconds(4), 2.75)
        self.assertEqual(clock.at(6), (4, 80))
        self.assertAlmostEqual(clock.at(clock.seconds(Fraction(1, 3)))[0], 1/3)

    def test_frame_boundary_and_offbeat(self):
        clock = one_bar()
        # The third of a beat lands exactly at frame 5. The next note falls mid-frame.
        self.assertLess(clock.frame_time(4/30, 30), 1/6)
        self.assertEqual(clock.frame_time(5/30, 30), 1/6)
        self.assertEqual(clock.frame_time(37/30, 30), 1.25)
        self.assertLess(clock.frame_time(.5, 30), .54)

    def test_engraving_matches_pitches_independent_of_resolution(self):
        one_bar().check_score(one_bar(480))
        with self.assertRaisesRegex(ValueError, "Performance notes"):
            one_bar().check_score(one_bar(pitch=61))

    def test_note_centres_take_priority_over_rests(self):
        marks = [mark("staff", 0, 10, 10), mark("staff", 0, 10, 30),
                 mark("bar", 4, 100, 10), mark("note", 0, 20, 8),
                 mark("note", 0, 22, 15), mark("rest", 0, 13, 30),
                 mark("note", "1/3", 31, 5), mark("note", 2, 75, 22)]
        page = SimpleNamespace(number=0, get_links=lambda: marks)
        line, = systems([page], one_bar())
        self.assertEqual(line.cursor(0), 21)
        self.assertEqual(line.cursor(1/3), 31)
        self.assertEqual(line.cursor(3), 87.5)
        self.assertEqual(line.cursor(4), 100)
        self.assertLess(line.top, 5)
        marks.pop()
        with self.assertRaisesRegex(ValueError, "No printed note"):
            systems([page], one_bar())

    @unittest.skipUnless(find_spec("pymupdf") and find_spec("PIL") and shutil.which("fc-match"),
                         "Install the video extra and Fontconfig for the engraving test")
    def test_lilypond_to_still(self):
        try:
            tool("lilypond")
        except ValueError:
            self.skipTest("LilyPond not installed")
        with tempfile.TemporaryDirectory() as tmp:
            dest = Path(tmp)
            source = dest / "example.ly"
            source.write_text(r'''
\version "2.26.0"
\score {
  \new PianoStaff <<
    \new Staff { \time 4/4 \tempo 4 = 120 \tuplet 3/2 { c'8 d' ees' } g'2. \break f'1 | }
    \new Staff { \clef bass <c g>1 | <f, c>1 | }
  >>
  \layout {}
  \midi {}
}
''')
            audio = dest / "piano.wav"
            with wave.open(str(audio), "wb") as wav:
                wav.setparams((1, 2, 8000, 0, "NONE", ""))
                wav.writeframes(bytes(4 * 2 * 8000))
            still = dest / "frame.png"
            subprocess.run([sys.executable, ROOT / "scripts/build_score_video.py",
                            "--score", source, "--audio", audio, "--height", "720",
                            "--still", "2.1", "--output", still], check=True)
            from PIL import Image
            with Image.open(still) as frame:
                self.assertEqual(frame.size, (1280, 720))
                # Immediately after the line break, the marker is in the lower system.
                pixels = frame.crop((0, 375, 1280, 648)).getcolors(1280 * 273)
                self.assertTrue(any(r > g + 60 and r > b + 65 for _, (r, g, b) in pixels))
