"""Exercise the LMMS automation links and the actual plugin without sample banks."""
from pathlib import Path
import tempfile
import unittest
import xml.etree.ElementTree as ET

import mido
import numpy as np
import soundfile as sf

from bby_compose.lmms_performance import (
    dispatched, grid, piano_excerpt, queues_on_grid, render_native, verify_trace, write_project,
)
from bby_compose.orchestra import Part, RATE
from bby_compose.production import ROOT, prepare


def song(*tracks):
    mid = mido.MidiFile(ticks_per_beat=384)
    for name, events in tracks:
        track = mido.MidiTrack()
        track.name = name
        previous = 0
        for tick, msg in events:
            track.append(msg.copy(time=tick - previous))
            previous = tick
        mid.tracks.append(track)
    return mid


def cc(number, value, channel=0):
    return mido.Message('control_change', control=number, value=value, channel=channel)


def note(key=60, velocity=72):
    return mido.Message('note_on', note=key, velocity=velocity)


class AutomationTests(unittest.TestCase):
    def test_shared_piano_controls_and_targets_survive_production_copy(self):
        mid = song(('Right:', [(0, note()), (383, note(60, 0))]),
                   ('Left:', [(0, note(48)), (384, note(48, 0))]),
                   ('Pedals', [(24, cc(64, 127)), (24, cc(64, 127, 1)),
                               (30, cc(66, 127)), (380, cc(64, 0)), (400, cc(66, 0))]))
        with tempfile.TemporaryDirectory() as directory:
            folder = Path(directory)
            patch = folder / 'test.sfz'
            patch.touch()
            parts = {'Piano': Part(str(patch))}
            tracks, tempos, end, moved = grid(piano_excerpt(mid, 1, 1), parts)
            self.assertEqual(tracks['Piano'][1], {64: [(3, 127), (48, 0)], 66: [(4, 127), (50, 0)]})
            self.assertEqual(moved, {'off': 1, 'cc64': 1, 'cc66': 1})
            self.assertEqual(end, 192)
            project = folder / 'project.mmp'
            write_project(project, parts, tracks, tempos, end)
            copy = folder / 'production.mmp'
            prepare(project, patch, copy)
            root = ET.parse(copy)
            ids = {root.find(f'.//bbysfizz/cc{c}').get('id') for c in (64, 66)}
            self.assertEqual(len(ids), 2)
            self.assertEqual(ids, {o.get('id') for o in root.findall('.//automationpattern/object')})
            self.assertIsNone(root.find('.//cc1'))
            self.assertTrue(all(p.get('prog') == '0' for p in root.findall('.//automationpattern')))
            self.assertEqual(len(root.findall('.//instrumenttrack')), 1)

    def test_tick_collisions_and_unreleased_pedals_are_errors(self):
        for events, error in [
                ([(0, cc(1, 70)), (1, cc(1, 71))], 'two CC1'),
                ([(0, cc(66, 127))], 'unreleased')]:
            mid = song(('Solo', events + [(8, note()), (40, note(60, 0))]))
            with self.assertRaisesRegex(ValueError, error):
                grid(mid, {'Solo': Part('unused')})

    def test_local_cc_and_short_switch_across_tempo_change(self):
        mid = song(('Tempo', [(384, mido.MetaMessage('set_tempo', tempo=600000))]),
                   ('Strings:', [(0, cc(1, 85)), (0, note(36)), (1, note(36, 0)),
                                 (384, note()), (768, note(60, 0))]),
                   ('Wind', [(0, note()), (768, note(60, 0))]))
        parts = {'Strings': Part('a', switches=[(0, 36)]), 'Wind': Part('b')}
        tracks, tempos, end, moved = grid(mid, parts)
        self.assertEqual(moved, {'off': 1})
        queues, frames = queues_on_grid(tracks, tempos, end, parts)
        self.assertEqual(frames, 52800)
        self.assertEqual([t for t, _ in queues['Strings']], [0, 0, 0, 500, 24000, 24000, 52800])
        self.assertEqual(queues['Strings'][1][1].control, 1)
        self.assertFalse(any(m.type == 'control_change' for _, m in queues['Wind']))

    @unittest.skipUnless((ROOT / '.tools/lmms-app/lmms').is_file() and
                         (ROOT / '.tools/lmms-plugin-dir/libbbysfizz.so').is_file(),
                         'project-local LMMS adapter missing')
    def test_offline_export_dispatch_and_sustain(self):
        with tempfile.TemporaryDirectory() as directory:
            folder = Path(directory)
            sf.write(folder / 'tone.wav', np.full(RATE, .1), RATE)
            patch = folder / 'tone.sfz'
            patch.write_text('<region> sample=tone.wav key=60 loop_mode=no_loop ampeg_release=0.02')
            parts = {'Keys': Part(str(patch)), 'Wheel': Part(str(patch))}
            mid = song(('Keys', [(0, note()), (24, cc(64, 127)), (96, note(60, 0)),
                                 (384, cc(64, 0)), (408, cc(66, 127)), (416, cc(66, 0))]),
                       ('Wheel', [(0, cc(1, 0)), (0, note()), (24, cc(1, 79)),
                                  (48, note(60, 0)), (384, cc(1, 32))]))
            tracks, tempos, end, _ = grid(mid, parts)
            queues, _ = queues_on_grid(tracks, tempos, end, parts)
            path = folder / 'song.mmp'
            write_project(path, parts, tracks, tempos, end)
            audio, log = render_native(folder / 'export', path)
            report = verify_trace(log, queues)
            self.assertEqual(report['cc1'], dict(count=3, max_error_frames=0))
            self.assertEqual(report['cc64'], dict(count=2, max_error_frames=0))
            self.assertEqual(report['cc66'], dict(count=2, max_error_frames=0))
            wheel = [e for e in dispatched(log) if e[0] == 'Wheel']
            self.assertEqual(wheel[0], ('Wheel', 0, 'cc', 1, 0))
            self.assertEqual(wheel[1][2], 'on')
            self.assertGreater(np.max(abs(audio[15000:20000])), 1e-4)
            self.assertFalse(audio[30000:].any())
            with self.assertRaises(ValueError):
                verify_trace(log.replace('type=cc; key=64', 'type=cc; key=65'), queues)
