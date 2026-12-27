"""The concert arrangement must be rebuildable without a previous piano render."""
from collections import Counter
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

import mido

from bby_compose.cli import ROOT, tool
from bby_compose.orchestra import Part, absolute, schedule
from bby_compose.score_sync import Performance

ARRANGEMENT = ROOT / 'compose/bby_a1_signal_orchestra'


class SignalOrchestraTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        try:
            tool('lilypond')
        except ValueError:
            raise unittest.SkipTest('LilyPond not installed')
        cls.enterClassContext(patch.object(sys, 'path', [str(ARRANGEMENT), *sys.path]))
        import score
        import render
        import engrave
        cls.folder = Path(cls.enterClassContext(tempfile.TemporaryDirectory()))
        cls.strikes, cls.tempos = score.read_piano(cls.folder / 'source')
        cls.notes = score.arrange(cls.strikes)
        cls.midi = render.performance(cls.notes, cls.tempos, 1, 241, cls.folder)
        cls.pages = engrave.write(cls.notes, cls.folder, cls.tempos)

    def test_conductor_score_retains_every_piano_attack(self):
        path = self.folder
        piano = Performance(mido.MidiFile(path / 'source/signal-performance.midi'))
        conductor = Performance(mido.MidiFile(path / 'score.midi'))
        self.assertEqual(piano.end, 241 * 4)
        self.assertEqual(conductor.end, piano.end)
        self.assertEqual(piano.attacks.total(), 4241)
        self.assertEqual(piano.attacks - conductor.attacks, Counter())
        self.assertEqual(conductor.attacks.total(), len(self.notes))
        self.assertEqual(sum(n.lead for n in self.strikes), 558)
        self.assertEqual(sorted(self.pages), list(range(1, 242)))
        self.assertNotIn('warning:', (path / 'score.lilypond.log').read_text())

    def test_instrument_assignments_and_timing_survive_routing(self):
        from render import PLAYERS
        config = json.loads(self.midi.with_suffix('.orchestra.json').read_text())
        parts = {name: Part(**part) for name, part in config['parts'].items()}
        performance, queues, frames = schedule(mido.MidiFile(self.midi), parts)
        self.assertEqual(frames, 22825068)
        self.assertEqual(len(queues), len(parts))
        actual = Counter()
        tempos = []
        for track in performance.tracks:
            name = track.name.removesuffix(' pizz').removesuffix(' short')
            for t, msg in absolute(track):
                if msg.type == 'set_tempo':
                    tempos.append((t, msg.tempo))
                if msg.type == 'note_on' and msg.velocity:
                    actual[name, t, msg.note] += 1
        self.assertEqual(tempos, self.tempos)
        self.assertEqual(len(tempos), 83)
        expected = Counter((PLAYERS[n.part][0], n.tick, n.key) for n in self.notes)
        self.assertEqual(actual, expected)

    def test_violin_entry_and_brass_handoff(self):
        opening = [n for n in self.notes if n.bar == 1]
        self.assertEqual([n.part for n in opening], ['sv'] * 6)
        self.assertEqual(min(n.bar for n in self.notes if n.part == 'hp'), 5)
        echo = [n for n in self.notes if n.part == 'sv' and n.bar == 182 and 96 <= n.pos < 144]
        self.assertEqual([(n.key, n.length) for n in echo], [(n.key, n.length) for n in opening])
        self.assertTrue(all(n.style != 'pizz' for n in self.notes if n.bar < 50))
        for bar in (15, 16):
            parts = {n.part for n in self.notes if n.bar == bar}
            self.assertTrue({'tpt', 'tbn', 'sn', 'tim'} <= parts)
        for part in ('h1', 'v1'):
            pickup = [n for n in self.notes if n.part == part and n.bar == 18 and n.lead]
            self.assertEqual([n.pos for n in pickup], [144, 168])
        self.assertFalse(any(n.bar >= 50 and n.part == 'sn' for n in self.notes))

    def test_first_statement_replies_and_trumpet_break(self):
        def pitches(part, bar):
            return [n.key for n in self.notes if n.part == part and n.bar == bar]

        self.assertEqual(pitches('tbn', 20), [60, 58, 57])
        self.assertEqual(pitches('tbn', 22), [63, 62, 61])
        for bar, high in ((26, 88), (27, 87)):
            self.assertEqual(pitches('fl', bar), [high])
            self.assertEqual(pitches('bn', bar), [62, 67, 66])
        self.assertEqual(pitches('fl', 40), [84, 86] * 4)
        self.assertEqual(pitches('solo', 46), [67, 74, 75, 74, 70])
        self.assertEqual(pitches('solo', 47), [75])
        for part in ('sn', 'tim', 'bd', 'cym', 'tpt'):
            self.assertFalse(pitches(part, 46))
        self.assertEqual([n.pos for n in self.notes if n.bar == 47 and n.part == 'cym'], [48, 96])

    def test_held_chord_yields_before_the_five_strokes(self):
        from render import expression
        for part in ('tpt', 'v1', 'v2', 'cb'):
            line = [n for n in self.notes if n.part == part and n.bar == 239]
            levels = [value for _, value in expression(line, 0)]
            self.assertGreater(levels[0] - levels[-1], 30)

    def test_recurrences_in_the_inner_parts(self):
        for part, bar, positions, key in [
                ('vc', 4, [96, 108, 120, 144, 168], 43),
                ('vc', 205, [0, 72, 96, 144], 48),
                ('vc', 206, [0], 48),
                ('va', 209, [0, 72, 96, 144], 60),
                ('va', 210, [0], 60),
                ('v1', 241, [0, 24, 48, 72], 84),
                ('fl', 241, [12, 24, 48, 72], 84)]:
            with self.subTest(part=part, bar=bar):
                attacks = [n.pos for n in self.notes if (n.part, n.bar, n.key) == (part, bar, key)]
                self.assertEqual(attacks, positions)
        for part, bar in [('cl', 215), ('va', 218)]:
            pitches = [n.key for n in self.notes if n.part == part and n.bar == bar and n.lead]
            self.assertEqual(pitches[:3], [55, 55, 60])
