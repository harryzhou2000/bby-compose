"""Track routing, sample clocks and native playback without requiring VPO downloads."""
import json
from pathlib import Path
import tempfile
import unittest

import mido
import numpy as np
import soundfile as sf

from bby_compose.cli import compile_midi, tool
from bby_compose.a1_piano import stereo_room
from bby_compose.orchestra import Part, ROOT, RATE, VPO, check_vpo, render, schedule
from bby_compose.sfizz import LIBRARY


def phrase(name, channel=0, pitch=60, start=0, duration=480):
    return mido.MidiTrack([
        mido.MetaMessage('track_name', name=name),
        mido.Message('note_on', channel=channel, note=pitch, velocity=96, time=start),
        mido.Message('note_on', channel=channel, note=pitch, velocity=0, time=duration),
    ])


class ScheduleTests(unittest.TestCase):
    def test_shared_clock_across_tracks_and_late_trailing_rest(self):
        mid = mido.MidiFile(ticks_per_beat=480)
        mid.tracks.append(phrase('A:', start=1, duration=481))
        mid.tracks.append(phrase('B:', start=240))
        mid.tracks.append(mido.MidiTrack([
            mido.MetaMessage('set_tempo', tempo=1000000, time=240),
            mido.MetaMessage('end_of_track', time=720),
        ]))
        perf, queues, frames = schedule(mid, {'B': Part('same'), 'A': Part('same')})
        self.assertEqual(frames, 84000)
        self.assertEqual([s for s, m in queues['A']], [50, 12000, 36200])
        self.assertEqual([s for s, m in queues['B']], [12000, 12000, 60000])
        self.assertAlmostEqual(perf.length, frames / RATE)

    def test_controllers_and_switches_remain_local(self):
        mid = mido.MidiFile(ticks_per_beat=480)
        mid.tracks.extend([phrase('A', 2), phrase('B', 2)])
        mid.tracks[1].insert(1, mido.Message('control_change', channel=2, control=64, value=127))
        mid.tracks[1].insert(2, mido.Message('pitchwheel', channel=2, pitch=-256))
        perf, queues, _ = schedule(mid, {
            'A': Part('a', cc1=[(0, 90), (1, 92)], switches=[(0, 41)]),
            'B': Part('b')})
        self.assertEqual([m.type for _, m in queues['B']],
                         ['control_change', 'pitchwheel', 'note_on', 'note_on'])
        self.assertEqual([(s, m.value) for s, m in queues['A'] if m.type == 'control_change'],
                         [(0, 90), (12000, 91), (24000, 92)])
        self.assertEqual([(s, m.note) for s, m in queues['A'] if hasattr(m, 'note')],
                         [(0, 41), (0, 60), (50, 41), (24000, 60)])
        self.assertEqual(perf.tracks[0][0].type, 'track_name')
        self.assertTrue(all(m.channel == 2 for _, m in queues['A']))
        self.assertEqual(len(mid.tracks[0]), 3)

    def test_reject_bad_routes_and_events(self):
        for tracks, config, error in [
            ([phrase('A'), phrase('A:')], {'A': Part('a')}, 'duplicate'),
            ([phrase('B')], {'A': Part('a')}, 'unmapped'),
            ([phrase('A')], {'A': Part('a'), 'B': Part('b')}, 'No matching'),
            ([phrase('A')[:-1]], {'A': Part('a')}, 'hanging'),
            ([phrase('A')], {'A': Part('a', cc1=[(0, 128)])}, 'automation'),
            ([phrase('A')], {'A': Part('a', switches=[(1, 36)])}, 'automation'),
        ]:
            with self.subTest(error=error), self.assertRaisesRegex(ValueError, error):
                mid = mido.MidiFile()
                mid.tracks.extend(tracks)
                schedule(mid, config)
        mid = mido.MidiFile()
        mid.tracks.append(phrase('A'))
        mid.tracks[0].insert(1, mido.Message('control_change', control=1, value=11))
        with self.assertRaisesRegex(ValueError, 'both'):
            schedule(mid, {'A': Part('a', cc1=[(0, 12)])})

    def test_vpo_missing_region_and_bad_switch(self):
        with tempfile.TemporaryDirectory() as folder:
            sfz = Path(folder) / 'patch.sfz'
            sfz.write_text('<group> sw_last=c2\n<region> sample=a.wav\n<region> sample=b.wav\n')
            with self.assertRaisesRegex(ValueError, 'Incomplete'):
                check_vpo(sfz, Part('patch'), {'preloaded': 1, 'regions': 2})
            with self.assertRaisesRegex(ValueError, 'keyswitch'):
                check_vpo(sfz, Part('patch', switches=[(0, 41)]), {'preloaded': 2, 'regions': 2})

    def test_full_score_and_mapping(self):
        try:
            tool('lilypond')
        except ValueError:
            self.skipTest('LilyPond unavailable')
        score = ROOT / 'compose/breakwater/breakwater.ly'
        config = json.loads(score.with_suffix('.orchestra.json').read_text())
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / 'test.midi'
            compile_midi(score, path)
            midi = mido.MidiFile(path)
        perf, queues, frames = schedule(midi, {n: Part(**p) for n, p in config['parts'].items()})
        self.assertEqual(len(queues), 20)
        self.assertEqual(frames, round(midi.length * RATE))
        self.assertEqual(sum(m.type == 'note_on' and m.velocity > 0 for m in midi), 390)
        self.assertEqual(sum(m.type == 'note_on' and m.velocity > 0 for m in perf), 397)
        self.assertEqual({m.channel for m in perf if m.type == 'note_on'}, {0})
        self.assertEqual(sum(m.type == 'set_tempo' for m in perf), 4)


@unittest.skipUnless(LIBRARY.is_file(), 'Project-local sfizz not built')
class NativeTests(unittest.TestCase):
    def test_parallel_release_tails_match_serial_mix(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            sf.write(folder / 'sample.wav', .25 * np.sin(np.arange(RATE) * .1), RATE)
            (folder / 'probe.sfz').write_text(
                '<region> sample=sample.wav key=60 ampeg_release=0.2\n')
            score = folder / 'notes.mid'
            midi = mido.MidiFile()
            midi.tracks.extend([phrase('Early', duration=64), phrase('Late', start=240)])
            midi.save(score)
            score.with_suffix('.orchestra.json').write_text(json.dumps({
                'room': 0, 'parts': {t.name: {'sfz': 'probe.sfz'} for t in midi.tracks}}))
            serial = render(score, folder / 'serial', bank=folder, stems=True, log_native=True)
            parallel = render(score, folder / 'pool', bank=folder, stems=True, jobs=2, log_native=True)
            self.assertEqual(serial['wav_sha256'], parallel['wav_sha256'])
            for part in parallel['parts'].values():
                stem = sf.info(folder / 'pool' / part['stem'])
                self.assertEqual(stem.frames, serial['dry_frames'])

    @unittest.skipUnless((VPO / 'libs').is_dir(), 'VPO not installed')
    def test_installed_orchestra_stems_rebuild_the_master(self):
        try:
            tool('lilypond')
        except ValueError:
            self.skipTest('LilyPond unavailable')
        score = ROOT / 'compose/breakwater/breakwater.ly'
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / 'orchestra'
            report = render(score, out, stems=True, log_native=True)
            self.assertEqual(len(report['parts']), 20)
            dry = np.zeros((report['dry_frames'], 2), dtype=np.float32)
            for name, part in report['parts'].items():
                with self.subTest(part=name):
                    stem, rate = sf.read(out / part['stem'], dtype='float32')
                    self.assertEqual(rate, RATE)
                    self.assertEqual(stem.shape, dry.shape)
                    self.assertGreater(np.max(abs(stem)), 1e-6)
                    self.assertTrue(np.isfinite(stem).all())
                    self.assertFalse(stem[-512:].any())
                    self.assertEqual(part['final_voices'], 0)
                    self.assertEqual(part['events']['note_on'], part['events']['note_off'])
                    dry += stem
            master, rate = sf.read(out / 'mix.wav')
            self.assertEqual(rate, RATE)
            self.assertFalse(master[-4096:].any())
            self.assertAlmostEqual(20 * np.log10(abs(master).max()), -1.3, places=4)
            dry = np.pad(dry, ((0, len(master) - len(dry)), (0, 0)))
            rebuilt = stereo_room(dry, width=1, wet=report['room']) * 10**(report['master_gain_db']/20)
            np.testing.assert_allclose(master, rebuilt, rtol=0, atol=2**-23)

    def test_two_voices_share_patch_and_channel_but_have_independent_dynamics(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            sf.write(folder / 'probe.wav', .3 * np.sin(np.arange(RATE) * .1), RATE)
            (folder / 'probe.sfz').write_text(
                '<group> group_label=probe volume=-24 gain_cc1=24 ampeg_release=0.03\n'
                '<region> sample=probe.wav key=60\n')
            score = folder / 'probe.mid'
            midi = mido.MidiFile()
            midi.tracks.extend([phrase('First', start=13), phrase('Second', start=13)])
            midi.save(score)
            mapping = score.with_suffix('.orchestra.json')
            config = {'room': 0, 'parts': {
                'First': {'sfz': 'probe.sfz', 'cc1': [[0, 0]], 'pan': -1},
                'Second': {'sfz': 'probe.sfz', 'cc1': [[0, 127]], 'pan': 1}}}
            mapping.write_text(json.dumps(config))
            out = folder / 'output'
            report = render(score, out, bank=folder, stems=True)
            mix, rate = sf.read(out / 'mix.wav')
            self.assertEqual(rate, RATE)
            self.assertEqual(sf.info(out / 'mix.wav').subtype, 'PCM_24')
            self.assertEqual(len(mix), report['frames'])
            self.assertEqual(np.max(abs(mix[-512:])), 0)
            self.assertEqual(np.max(abs(mix[:650])), 0)
            self.assertGreater(np.max(abs(mix[650:700])), 0)
            self.assertGreater(np.max(abs(mix[:, 1])), 10 * np.max(abs(mix[:, 0])))
            stems = np.zeros_like(mix)
            for i, part in enumerate(report['parts'].values()):
                self.assertEqual(part['ignored_opcodes'], ['group_label'])
                self.assertEqual(part['final_voices'], 0)
                self.assertEqual(part['events']['note_off'], 1)
                stem, _ = sf.read(out / part['stem'])
                self.assertEqual(np.max(abs(stem[:, 1-i])), 0)
                stems += stem
            np.testing.assert_allclose(mix, stems * 10 ** (report['master_gain_db']/20), atol=2e-7)
            with self.assertRaises(FileExistsError):
                render(score, out, bank=folder)
            midi.tracks[0] = phrase('First', pitch=62)
            midi.save(score)
            with self.assertRaisesRegex(ValueError, 'First: silent'):
                render(score, folder / 'bad', bank=folder)
            self.assertFalse((folder / 'bad/mix.wav').exists())
