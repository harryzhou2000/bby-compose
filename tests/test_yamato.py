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
                ("reduction", ROOT / "compose/bby_a1_signal_orchestra/reduction.ly"),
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

    def test_four_trumpet_calls_and_answers(self):
        # Check against the stereo reading independently of either score.
        trumpet = {(t, k): d for h, t, k, d, _ in events(self.midis["song"]) if h == 1}
        right = {(t, k): d for h, t, k, d, _ in events(self.midis["piano"]) if h == 0}
        for bar, pitches, fourth in [(15, (67, 72, 74), (132, 144, 168)),
                                     (16, (74, 77, 79), (132, 156, 168))]:
            with self.subTest(bar=bar):
                tv = (bar - 9) * 192 + 48  # One beat of lead-in on the TV clock.
                piano = (bar - 1) * 192
                times = (0, 12, 24, 48, 60, 72, 96, 108, 120) + fourth
                calls = list(zip(times, pitches * 4))
                self.assertEqual(sorted((t - tv, k) for t, k in trumpet if tv <= t < tv + 192),
                                 calls)
                for t, k in calls:
                    self.assertEqual(right[piano + t, k + 12], trumpet[tv + t, k])
                    if bar == 16:
                        self.assertEqual(right[piano + t, k], trumpet[tv + t, k])
        # The fourth D sounds across the downstroke on beat four.
        self.assertEqual(right[15 * 192 + 132, 74], 24)

    def test_fanfare_run_and_march(self):
        notes = events(self.midis["piano"])
        start = 14 * 192
        right = {(t - start, k) for h, t, k, _, _ in notes if h == 0}
        # The rising inner voice meets the last D, then hands back to the brass.
        run = [(132, 72), (144, 75), (150, 77), (156, 79), (162, 82),
               (168, 86), (180, 87), (186, 89)]
        self.assertTrue(set(run) <= right)
        # A-flat and G in the spaces after the first two answers.
        echoes = {(t - 192, k) for t, k in right if 192 <= t < 384 and t % 48 >= 36 and k >= 91}
        self.assertEqual(echoes, {(36, 92), (42, 91), (84, 92), (90, 91)})
        march = start + 2 * 192
        bass = [min(k for h, t, k, _, _ in notes if h == 1 and t == march + i * 48)
                for i in range(4)]
        self.assertEqual(bass, [36, 43, 36, 43])
        self.assertTrue({(3 * 192 + t, 67) for t in (144, 168)} <= right)

    def test_first_statement_piano_replies(self):
        piano = events(self.midis["piano"])
        # Keep the gaps at the end of 27 and 41. No F-sharp over the
        # open fifths in 26 or the dominant seventh in 45.
        for bar, start, end, expected in [
                (22, 48, 144, [(48, 75), (72, 74), (96, 73)]),
                (26, 1, 120, [(72, 65), (96, 64)]),
                (27, 0, 192, [(0, 63), (48, 62), (72, 67), (96, 65), (120, 63)]),
                (32, 48, 144, [(48, 70), (84, 70), (96, 71)]),
                (38, 96, 144, [(96, 72), (108, 75), (120, 77), (132, 79)]),
                (41, 0, 192, [(0, 79), (48, 77), (72, 75), (96, 74)]),
                (45, 96, 192, [(96, 71), (96, 79), (144, 74), (168, 77)]),
                (47, 0, 192, [(0, 75), (0, 87), (48, 80), (96, 74), (96, 86), (144, 77)])]:
            with self.subTest(bar=bar):
                actual = sorted((t % 192, k) for h, t, k, _, _ in piano
                                if h == 0 and t // 192 == bar - 1 and start <= t % 192 < end)
                self.assertEqual(actual, expected)

    def test_replies_preserve_bass_and_melody_dynamics(self):
        # A temporary LilyPond voice can reset the main voice's dynamic.
        # Compare velocities as well as pitches, onsets and releases.
        melody = {(t + 31 * 48, k + 24) for h, t, k, _, _ in events(self.midis["song"]) if h == 0}

        def unchanged(name):
            return sorted((h, t, k, d, v) for h, t, k, d, v in events(self.midis[name])
                          if h == 1 or (t, k) in melody or not 17 * 192 <= t < 49 * 192)

        self.assertEqual(unchanged("piano"), unchanged("reduction"))

    def test_drum_replies_under_the_brass(self):
        notes = events(self.midis["piano"])
        # Sixteenth positions from the kick at TV 0:12. In bar 16 the
        # last snare stroke coincides with the F leading to the final G.
        for bar, strokes in [(15, [0, 1, 2, 4, 6, 8, 10, 11, 13, 14]),
                             (16, [0, 1, 4, 5, 8, 11, 13, 14])]:
            with self.subTest(bar=bar):
                start = (bar - 1) * 192
                left = [(t - start, k, d) for hand, t, k, d, _ in notes
                        if hand == 1 and start <= t < start + 192]
                self.assertEqual(sorted({t for t, _, _ in left}), [12 * i for i in strokes])
                self.assertEqual([t for t, k, _ in left if k == 43], [0, 48, 96, 132, 168])
                self.assertEqual([t for t, k, _ in left if k == 31], [0, 96] if bar == 15 else [])
                self.assertLess(max(d for t, _, d in left if t == 156), 12)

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

    def test_sostenuto_catches_only_the_open_bass(self):
        player = run_path(str(ROOT / "compose/bby_a1_signal/render.py"))
        midi = deepcopy(self.midis["piano"])
        player["pedal_track"](midi)
        notes = events(midi)
        tick = 0
        catches = []
        for msg in midi.tracks[-1]:
            tick += msg.time * 48 / midi.ticks_per_beat
            if msg.type == "control_change" and msg.channel == 0 and msg.control == 66:
                catches.append((int(tick // 192) + 1, msg.value))
                if msg.value:
                    keys = {k for _, t, k, length, _ in notes if t <= tick < t + length}
                    self.assertEqual(keys, {34, 41, 46})
        self.assertEqual(catches, [(73, 127), (73, 0), (87, 127), (87, 0)])
        self.assertEqual([v for _, k, v in player["schedule"](midi) if k == -66],
                         [127, 0, 127, 0])

    def test_largamente_cadence(self):
        midi = self.midis["piano"]
        notes = events(midi)
        # Three equal half notes, each the length of a whole bar at 132.
        cadence = [(t, k, length) for h, t, k, length, _ in notes
                   if h == 0 and 95 * 192 <= t < 97 * 192 and k >= 84]
        self.assertEqual(cadence, [(95 * 192 + i * 96, k, 96) for i, k in enumerate((87, 86, 84))])
        tick, changes = 0, []
        for msg in mido.merge_tracks(midi.tracks):
            tick += msg.time
            if msg.type == "set_tempo" and 93 * 4 <= tick / midi.ticks_per_beat <= 97 * 4:
                changes.append((tick / midi.ticks_per_beat, round(mido.tempo2bpm(msg.tempo))))
        self.assertEqual(changes, [(372, 132), (380, 66), (388, 116)])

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
        # The single A-flat reaches into the held E-flat, then the
        # right hand catches G at the head of the run.
        self.assertEqual(sounding(212, 144, 1), {68})
        self.assertEqual(sounding(212, 144, 0), {75})
        self.assertEqual(sounding(213, 0, 0), {67, 74})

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
        # Clear each of the six chromatic chords without releasing the high G.
        start = 23 * 192
        self.assertEqual([t - start for t, v in pedal if start <= t < start + 192 and v == 0],
                         [26, 58, 90, 122, 154, 186])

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

    def test_ritorno_hidden_march(self):
        notes = events(self.midis["piano"])
        # Keep A1's onsets and turn the third C in opposite directions.
        line = [(0, 0, 24), (72, 0, 21), (96, 0, 12), (144, 0, 24),
                (192, 0, 24), (240, 3, 24), (288, 7, 48)]
        for bar, tonic in [(205, 48), (209, 60)]:
            with self.subTest(bar=bar):
                start = (bar - 1) * 192
                phrase = [(h, t - start, k, length) for h, t, k, length, _ in notes
                          if start <= t < start + 384]
                for t, step, length in line:
                    self.assertIn((1, t, tonic + step, length), phrase)
                self.assertIn((1, 24, tonic - 5, 24), phrase)
                turn = [k for h, t, k, _ in sorted(phrase) if h == 1 and 96 <= t < 144]
                self.assertEqual(turn, [48, 51, 55] if bar == 205 else [60, 58, 55])
                # In 205 the thumb briefly leaves the Cs. In 209 it
                # taps out their rhythm on G under the sustained E-flat.
                thumb = [min(k for h, at, k, _ in phrase if not h and t == at)
                         for t in (0, 72, 96, 144)]
                self.assertEqual(thumb, [60, 60, 63, 60] if bar == 205 else [67] * 4)
                self.assertIn((0, 72, 67 if bar == 205 else 75, 72), phrase)

    def test_ritorno_octaves_inside_the_chords(self):
        touch = run_path(str(ROOT / "compose/bby_a1_signal/render.py"))["touch"]
        notes = events(self.midis["piano"])
        keys = {}
        for hand, t, k, _, _ in notes:
            keys.setdefault((hand, t), set()).add(k)
        # F–G–F–E-flat, the rising triad and both G–G–C calls.
        for bar, offsets, pitches in [(207, (0, 72, 96, 144), (53, 55, 53, 51)),
                                      (210, (0, 48, 96), (60, 63, 67)),
                                      (215, (0, 48, 96), (55, 55, 60)),
                                      (218, (0, 48, 96), (55, 55, 60))]:
            for offset, pitch in zip(offsets, pitches):
                t = (bar - 1) * 192 + offset
                with self.subTest(bar=bar, offset=offset):
                    self.assertIn(pitch, keys[1, t])
                    self.assertIn(pitch + 12, keys[0, t])
                    left = touch(1, t, pitch, max(keys[1, t]), 64, {(t, pitch)}, {})
                    right = touch(0, t, pitch + 12, max(keys[0, t]), 64, {(t, pitch)}, {})
                    plain = touch(0, t, pitch + 12, max(keys[0, t]), 64, set(), {})
                    self.assertGreater(right, plain)
                    self.assertGreater(left, right)
                    self.assertGreaterEqual(left, 50)  # Firmer A1 piano layer.

    def test_ritorno_answers_on_the_held_notes(self):
        notes = events(self.midis["piano"])
        touch = run_path(str(ROOT / "compose/bby_a1_signal/render.py"))["touch"]
        # Give the right hand a sixth on beat three over the sustained
        # tenor. The original high pairs answer on beat four.
        for bar, held, sixth, reply in [(206, 55, (67, 75), (84, 84)),
                                        (208, 46, (65, 74), (82, 80))]:
            with self.subTest(bar=bar):
                start = (bar - 1) * 192
                self.assertIn((1, start + 96, held, 48), [n[:4] for n in notes])
                right = [max(k for h, t, k, _, _ in notes if h == 0 and t == start + offset)
                         for offset in (96, 120, 144, 168)]
                self.assertEqual(tuple(right), sixth + reply)
                leads = {(start + 96, held)}
                tenor = touch(1, start + 96, held, held, 64, leads, {})
                answers = [touch(0, start + 96 + i * 24, k, k, 64, leads, {})
                           for i, k in enumerate(right)]
                self.assertLess(max(answers), tenor)
                self.assertLess(answers[-1], answers[-2])

    def test_ritorno_two_pickups_inside_the_left_hand(self):
        notes = events(self.midis["piano"])
        for bar, lengths in [(215, [24, 24, 72]), (218, [48, 48, 144])]:
            with self.subTest(bar=bar):
                start = (bar - 1) * 192
                roll = {(t - start, k): length for h, t, k, length, _ in notes
                        if h == 1 and start <= t < start + 192}
                self.assertEqual([roll[t, k] for t, k in [(0, 55), (48, 55), (96, 60)]], lengths)
                self.assertIn((24, 48), roll)
                self.assertIn((72, 51 if bar == 215 else 48), roll)

    def test_ritorno_march_reaches_the_right_thumb(self):
        player = run_path(str(ROOT / "compose/bby_a1_signal/render.py"))
        notes = events(self.midis["piano"])
        start = 226 * 192
        top = {}
        for h, t, k, d, _ in notes:
            top[h, t] = max(top.get((h, t), (0, 0)), (k, d))

        def check(performance):
            return player["a1_return"](self.midis["piano"], performance, self.midis["song"], top)

        _, inner = check(notes)
        self.assertEqual(len(inner), 69)
        for bar in (215, 218):
            t = (bar - 1) * 192
            self.assertTrue({(t, 55), (t + 48, 55), (t + 96, 60)} <= inner)
        self.assertEqual([(t - start, k) for t, k in sorted(inner) if start <= t < start + 384],
                         [(0, 60), (96, 60), (144, 60), (192, 60), (240, 63), (288, 67)])
        # The C5 above it remains intact when the thumb's first C4 is lost.
        self.assertEqual(top[0, start][0], 72)
        with self.assertRaisesRegex(ValueError, "inner march"):
            check([n for n in notes if n[:3] != (0, start, 60)])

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

    def test_bar_24_chromatic_triplets(self):
        notes = events(self.midis["piano"])
        start = 23 * 192
        slots = [start + i * 32 for i in range(6)]
        # Hold G5 on beat one while the inner voice climbs B4–E5 over G–F–G♭–G–A♭–A.
        right = [{k for h, t, k, _, _ in notes if h == 0 and t == at} for at in slots]
        left = [{k for h, t, k, _, _ in notes if h == 1 and t == at} for at in slots]
        self.assertEqual(right, [{71, 79}, {69, 72}, {70, 73}, {71, 74}, {72, 75}, {73, 76}])
        self.assertEqual(left, [{43, 50}, {41, 48}, {42, 49}, {43, 50}, {44, 51}, {45, 52}])

    def test_fanfare_inner_voice_and_replies_in_onde(self):
        right = {(t, k): length for h, t, k, length, _ in events(self.midis["piano"]) if h == 0}
        start = 16 * 192
        self.assertGreater(right[start, 91], 192)  # G6 across the bar line.
        for i, k in enumerate([87, 86, 84, 83, 84]):
            self.assertIn((start + 48 * i, k), right)
        # The lower octaves of the two calls return in the running voice.
        for original, answer in [(15, 136), (16, 137)]:
            for i in range(3):
                at = (original - 1) * 192 + i * 12
                call = min(k for t, k in right if t == at)
                self.assertIn(((answer - 1) * 192 + 96 + i * 12, call), right)

    def test_interlude_and_scarf_bass(self):
        notes = events(self.midis["piano"])
        # D–E-flat–C–G over the second step of the descent.
        line = [max(k for h, t, k, _, _ in notes if h == 0 and t == 50 * 192 + offset)
                for offset in (0, 72, 96, 144)]
        self.assertEqual(line, [74, 75, 72, 67])
        for start, step in [(49 * 192, 192), (99 * 192 + 96, 48)]:
            bass = [min(k for h, t, k, _, _ in notes if h == 1 and t == start + i * step)
                    for i in range(4)]
            self.assertEqual(bass, [48, 46, 44, 43])

    def test_left_hand_prepares_the_next_bass(self):
        # Check movement between attacks as well as the span of each chord.
        left = {}
        for h, t, k, _, _ in events(self.midis["piano"]):
            if h == 1:
                left.setdefault(t, []).append(k)
        for first, last, limit in [(168, 173, 12), (236, 238, 19)]:
            attacks = sorted(t for t in left if (first - 1) * 192 <= t <= last * 192)
            for t, u in zip(attacks, attacks[1:]):
                if u - t <= 24:
                    distance = min(abs(k - n) for k in left[t] for n in left[u])
                    self.assertLessEqual(distance, limit, (t // 192 + 1, t % 192))
