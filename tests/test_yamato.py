"""Keep the transposed theme and the handoff before the final call in agreement."""

from copy import deepcopy
from pathlib import Path
from runpy import run_path
import tempfile
import unittest

import mido

from bby_compose.cli import ROOT, compile_midi, events, tool
from bby_compose.yamato import compare, onde_pitch, passages, return_melody, theme


class YamatoTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        try:
            tool("lilypond")
        except ValueError:
            raise unittest.SkipTest("LilyPond not installed")
        project = ROOT / "compose/space-battleship-yamato"
        cls.midis = {}
        with tempfile.TemporaryDirectory() as folder:
            for part, score in [
                ("song", project / "opening.ly"),
                ("sunset", project / "melodies/sunset.ly"),
                ("sorrow", project / "melodies/sorrow.ly"),
                ("piano", ROOT / "compose/bby_a1_signal/bby_a1_signal.ly"),
            ]:
                path = Path(folder) / f"{part}.midi"
                compile_midi(score, path)
                cls.midis[part] = mido.MidiFile(path)

    def test_instrumental_phrases(self):
        lines = compare(self.midis)
        for name, phrases, attacks in [("sunset", 11, 79), ("sorrow", 13, 89), ("song", 13, 109)]:
            spans = list(passages(name))
            self.assertEqual(len(spans), phrases)
            self.assertEqual(len(lines[name]), attacks)
            for t, _, _ in lines[name]:
                self.assertEqual(sum(start <= t < end for _, start, end in spans), 1)

    def test_repeated_d_fails_instrumental_check(self):
        song = deepcopy(self.midis["song"])
        # Simulate the old C–D–D–C error at bar 36, beat three.
        for track in song.tracks:
            tick = 0
            for msg in track:
                tick += msg.time
                if (msg.type in ("note_on", "note_off") and msg.channel == 0
                        and 143 <= tick / song.ticks_per_beat <= 144.5 and msg.note == 51):
                    msg.note = 50
        with self.assertRaisesRegex(ValueError, "Rise to the call"):
            compare(dict(self.midis, song=song))

    def test_rise_in_all_three_statements(self):
        attacks = {(hand, tick, key) for hand, tick, key, _, _ in events(self.midis["piano"])}
        phrase = [(0, 0), (48, 2), (96, 3), (168, 0), (192, 5), (240, 5), (264, 8), (288, 7)]
        for bar, tonic in [(44, 72), (88, 60), (138, 60)]:
            start = (bar - 1) * 192
            for offset, step in phrase:
                hand = int(bar == 138 and offset in (96, 168, 288))
                self.assertIn((hand, start + offset, tonic + step), attacks)
            self.assertFalse(any(t == start + 96 and key == tonic + 2 for _, t, key in attacks))

    def test_con_moto_bass_and_march(self):
        notes = events(self.midis["piano"])

        def bass(bar, offset=0):
            tick = (bar - 1) * 192 + offset
            return {k for h, t, k, _, _ in notes if h == 1 and t == tick}

        # Root, fifth, octave under the tenor and the ascending C–D–E♭.
        self.assertEqual(bass(63), {36, 43, 48})
        self.assertEqual([bass(88, t) for t in (0, 48, 96)],
                         [{32, 39, 44}, {34, 41, 46}, {36, 43, 48}])
        # The return delays the answering chord without delaying the tune.
        for bar, root, chord in [(72, 36, {48, 51, 55}), (73, 34, {46, 53, 58})]:
            self.assertEqual(bass(bar), {root, root + 7, root + 12})
            self.assertEqual(bass(bar + 14), bass(bar))
            self.assertEqual(bass(bar, 48), chord)
            self.assertEqual(bass(bar + 14, 72), chord)

    def test_second_statement_hands_at_220(self):
        notes = events(self.midis["piano"])
        for bar, pickup, chord in [(77, 72, {48, 55}), (79, 75, {51, 56})]:
            start = (bar - 1) * 192
            # Tie through beat three, then support the eighth-note pickup.
            def keys(hand, offset):
                return {k for h, t, k, _, _ in notes if h == hand and t == start + offset}

            with self.subTest(bar=bar):
                self.assertFalse(keys(1, 96))
                self.assertEqual(keys(0, 120), {pickup})
                self.assertEqual(keys(1, 120), chord)
                self.assertEqual(keys(0, 144), {74})  # D over B-flat and F
                self.assertEqual(keys(1, 144), {46, 53})
                self.assertEqual(keys(0, 168), {70})

    def test_bass_under_sustained_notes(self):
        notes = events(self.midis["piano"])

        def sounding(bar, offset, hand):
            at = (bar - 1) * 192 + offset
            return {k for h, t, k, length, _ in notes if h == hand and t <= at < t + length}

        # End Scarlet Scarf on the same B-flat in both registers.
        self.assertEqual(sounding(111, 144, 0), {58})
        self.assertEqual(sounding(111, 144, 1), {46})
        # The thumb takes E-flat after D has left the right hand.
        self.assertEqual(sounding(138, 96, 1), {51, 56, 63})
        self.assertNotIn(62, sounding(138, 96, 0))
        # A-flat supports the high E-flat just before A1's bass link.
        self.assertEqual(sounding(212, 144, 1), {44})

    def test_pedal_lifts_at_harmonic_changes(self):
        player = run_path(str(ROOT / "compose/bby_a1_signal/render.py"))
        midi = mido.MidiFile(ticks_per_beat=48)
        player["pedal_track"](midi)
        tick = 0
        pedal = []
        for msg in midi.tracks[-1]:
            tick += msg.time
            if msg.type == "control_change" and msg.control == 64 and msg.channel == 0:
                pedal.append((tick, msg.value))

        # Release before B-flat becomes B, the octave handoffs and F minor to C7.
        for bar, offset in [(12, 144), (115, 144), (126, 144), (129, 144),
                            (138, 96), (140, 72), (167, 144), (177, 168)]:
            at = (bar - 1) * 192 + offset
            with self.subTest(bar=bar):
                self.assertEqual([v for t, v in pedal if at - 16 <= t <= at], [0])
        # Carry the opening bass of III until just before beat four.
        start = 111 * 192
        self.assertEqual([(t - start, v) for t, v in pedal if start <= t < start + 144],
                         [(3, 127), (139, 0)])

    def test_development_and_return(self):
        notes = events(self.midis["piano"])

        def line(bar, hand):
            return {(t % 192, k) for h, t, k, _, _ in notes if h == hand and t // 192 == bar - 1}

        # The sixth passes to the bass, then recurs over the low G.
        self.assertTrue({(0, 67), (24, 75)} <= line(144, 0))
        self.assertTrue({(0, 48), (24, 56)} <= line(145, 1))
        self.assertEqual(line(184, 0), line(144, 0))
        for bar, hand in ((160, 1), (161, 0), (162, 1), (163, 0)):
            strokes = {t for t, _ in line(bar, hand) if t < 96}
            self.assertEqual(strokes, {0, 12, 24, 48, 72})
        self.assertEqual(line(192, 0), {(0, 55), (0, 67), (48, 55), (48, 67), (96, 60), (96, 72)})
        self.assertEqual(line(241, 1), {(t, 60) for t in (0, 12, 24, 48, 72)})

    def test_final_roll_resolves_the_raised_third(self):
        # The two hands change from D major to G7 together under the held D.
        notes = events(self.midis["piano"])
        for hand in (0, 1):
            steps = [(t % 192, k % 12) for h, t, k, _, _ in notes
                     if h == hand and t // 192 == 237]
            self.assertEqual({pc for t, pc in steps if t < 96} & {5, 6}, {6})
            self.assertEqual({pc for t, pc in steps if t >= 96} & {5, 6}, {5})

    def test_onde_octaves(self):
        notes = events(self.midis["piano"])
        line = theme(self.midis["song"], "song")
        attacks = {(t, k): h for h, t, k, _, _ in notes}
        played = []
        for i, (beat, key, _) in enumerate(line):
            sounding = onde_pitch(i, key)
            self.assertEqual(sounding % 12, key % 12)
            played.append((attacks[(beat + 407) * 48, sounding], sounding))
        self.assertEqual(len(played), 109)
        self.assertEqual(played[37:41], [(0, 72), (0, 72), (1, 60), (1, 60)])
        self.assertEqual(played[52:54], [(0, 84), (1, 72)])
        self.assertEqual(played[100:102], [(1, 67), (0, 79)])

    def test_song_cells_inside_development(self):
        notes = events(self.midis["piano"])
        for bar, hand, start, step, keys in [
            (144, 1, 96, 24, [50, 51, 48, 43]),
            (155, 1, 80, 16, [62, 63, 62, 58]),
            (171, 0, 0, 48, [72, 74, 75, 72]),
            (182, 0, 12, 12, [72, 74, 75, 72]),
        ]:
            attacks = {(t % 192, k) for h, t, k, _, _ in notes
                       if h == hand and t // 192 == bar - 1}
            for i, key in enumerate(keys):
                self.assertIn((start + step * i, key), attacks)

    def test_instrumental_pitches_on_a1_clock(self):
        notes = events(self.midis["piano"])
        lead = list(return_melody(theme(self.midis["song"], "song")))
        self.assertEqual([key for _, _, key in lead],
                         [72, 74, 75, 72, 77, 77, 80, 79, 79, 86, 87, 86, 82, 87, 86, 84])
        for _, beat, key in lead:
            self.assertEqual(max(k for h, t, k, _, _ in notes if h == 0 and t == 48 * beat), key)
        tenor = [(t, k) for h, t, k, _, _ in notes if h == 1 and t // 192 in (223, 224)]
        self.assertEqual([max(k for t, k in tenor if t == 223 * 192 + offset)
                          for offset in (48, 144, 192)], [65, 63, 65])
