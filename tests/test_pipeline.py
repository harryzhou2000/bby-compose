"""Regressions for actual source-to-playback fidelity, including overlapping unisons."""
from collections import Counter
from pathlib import Path
import json
import tempfile
import unittest

import mido
import numpy as np

from bby_compose.cli import (ROOT, apply_velocities, compile_midi, envelope,
                             events, expected_events, tool)
from bby_compose.lmms import extract, lily_source
from bby_compose.timing import tempo_changes, tempo_clock


class PipelineTests(unittest.TestCase):
    def test_historical_main_note_roundtrip(self):
        try:
            tool("lilypond")
        except ValueError:
            self.skipTest("LilyPond not installed")
        data = extract(ROOT / "BBY_A/bby_main.mmpz")
        self.assertEqual([t["name"] for t in data["tracks"]], ["Right", "Left"])
        self.assertEqual(data["bpm"], 160)
        self.assertEqual(sum(len(t["notes"]) for t in data["tracks"]), 1661)
        self.assertEqual(data["tracks"][0]["notes"][0]["pitch"], 55)
        with tempfile.TemporaryDirectory() as temporary:
            score = Path(temporary) / "roundtrip.ly"
            midi = Path(temporary) / "roundtrip.mid"
            score.write_text(lily_source(data))
            compile_midi(score, midi)
            mid = mido.MidiFile(midi)
            restored = apply_velocities(mid, data)
            self.assertEqual(restored["new_or_moved_notes"], 0)
            self.assertEqual(Counter(events(mid)), Counter(expected_events(data)))

    def test_volume_automation_reference_points(self):
        data = extract(ROOT / "BBY_A/bby_main.mmpz")
        # Choose sample rate 128 = ticks/second at 160 BPM, so one sample = one tick.
        right = envelope(data, data["tracks"][0], 1500, 128)
        left = envelope(data, data["tracks"][1], 3000, 128)
        self.assertAlmostEqual(right[192], .577)
        self.assertAlmostEqual(right[192+552], (.577+1)/2)
        self.assertAlmostEqual(right[192+1104], 1)
        self.assertAlmostEqual(left[192+2280], 1.015)
        self.assertAlmostEqual(left[192+2304], .453)
        self.assertTrue(np.isfinite(left).all())

    def test_stored_performance_is_from_canonical_source(self):
        stored = json.loads((ROOT / "compose/bby_a1/bby_a1.performance.json").read_text())
        fresh = extract(ROOT / "BBY_A/bby_a1.mmpz")
        lily_source(fresh)  # Assign deterministic per-voice MIDI channels.
        # Source path can be relative or absolute; compare the actual content instead.
        stored.pop("source")
        fresh.pop("source")
        self.assertEqual(stored, fresh)

    def test_canonical_a1_piano_notes_and_tempo_roundtrip(self):
        data = extract(ROOT / "BBY_A/bby_a1.mmpz")
        self.assertEqual([(t["name"], len(t["notes"])) for t in data["tracks"]],
                         [("Right", 837), ("Left", 841), ("Trial", 243)])
        self.assertEqual(data["tracks"][0]["volume"], [])  # RightVol is disconnected in A1.
        self.assertAlmostEqual(data["tracks"][0]["initial_volume"], 68.0068)
        changes = tempo_changes(data)
        self.assertEqual(changes[:2], [(0, 120), (2688, 180)])
        self.assertEqual(changes[-1], (21092, 144))
        with tempfile.TemporaryDirectory() as temporary:
            score = Path(temporary) / "a1.ly"
            midi = Path(temporary) / "a1.mid"
            score.write_text(lily_source(data))
            compile_midi(score, midi)
            mid = mido.MidiFile(midi)
            apply_velocities(mid, data)
            self.assertEqual(Counter(events(mid)), Counter(expected_events(data)))
            tick = 0
            tempos = []
            for message in mido.merge_tracks(mid.tracks):
                tick += message.time
                if message.type == "set_tempo":
                    tempos.append((tick*48/mid.ticks_per_beat, message.tempo))
            self.assertEqual(tempos, [(t, int(60_000_000/bpm)) for t, bpm in changes])
            ticks, seconds, intervals = tempo_clock(data)
            end = max(n["tick"]+n["duration"] for t in data["tracks"] for n in t["notes"])
            self.assertAlmostEqual(mid.length, seconds[-1]+(end-ticks[-1])*intervals[-1], places=5)

    def test_volume_automation_after_tempo_change(self):
        data = dict(bpm=120, master_volume=100,
                    tempo=[dict(tick=48, duration=96, mode="step", points=[[0, 60]])],
                    tracks=[dict(notes=[dict(tick=0, duration=144)])])
        track = dict(initial_volume=100,
                     volume=[dict(tick=96, duration=48, mode="step", points=[[0, 50]])])
        gain = envelope(data, track, 200, 100)
        # Tick 96 occurs at 1.5 seconds: 48 ticks at 120 BPM, then 48 at 60.
        self.assertAlmostEqual(gain[149], 1)
        self.assertAlmostEqual(gain[150], .5)


if __name__ == "__main__":
    unittest.main()
