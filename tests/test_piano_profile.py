"""Playback calibration keeps source dynamics while enriching the sound."""
from pathlib import Path
import json
import tempfile
import unittest

from bby_compose.piano_profile import profile


class PianoProfileTests(unittest.TestCase):
    def test_profile_preserves_samples_and_adds_separate_resonance(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            samples = [dict(file=f"samples/{pedal}-{layer}-{key:03}.wav", start=10,
                            rate=44100, sha256="original")
                       for pedal in ("close", "pedal")
                       for layer in ("pianissimo", "piano", "mezzopiano", "mezzoforte", "forte")
                       for key in range(21, 109)]
            manifest = root/"manifest.json"
            manifest.write_text(json.dumps(dict(edition="test", samples=samples, differences=[])))
            before = manifest.read_bytes()
            dry, dry_data = profile(root, root/"dry", resonance=False)
            wet, wet_data = profile(root, root/"wet", resonance=True)
            gentle, gentle_data = profile(root, root/"gentle", gentle_attacks=True)
            capped, capped_data = profile(root, root/"capped", max_layer="mezzoforte")
            self.assertEqual(manifest.read_bytes(), before)
            self.assertEqual(dry.read_text().count("<region>"), 880)
            self.assertEqual(wet.read_text().count("<region>"), 1320)
            self.assertIn("amp_veltrack=50", wet.read_text())
            self.assertIn("ampeg_release=0.65", wet.read_text())
            self.assertNotIn("xfin_lovel", wet.read_text())
            self.assertIn("lovel=57 hivel=87", wet.read_text())
            self.assertIn("lovel=1 hivel=21", wet.read_text())
            self.assertNotIn("trigger=release", wet.read_text())
            self.assertIn("offset=13240", wet.read_text())  # Preserve start + 300 ms.
            self.assertIn("group=1060 note_polyphony=4", wet.read_text())
            self.assertFalse(dry_data["settings"]["resonance"]["enabled"])
            self.assertTrue(wet_data["settings"]["resonance"]["enabled"])
            gentle_groups = [group.split("<region>")[0] for group in gentle.read_text().split("<group>")[1:]]
            self.assertEqual(sum("ampeg_start=" in group for group in gentle_groups), 4)
            self.assertTrue(all("ampeg_start=" not in group for group in gentle_groups if "volume=-18" in group))
            self.assertIn("ampeg_start=70 ampeg_attack=0.166666667", gentle.read_text())
            self.assertIn("ampeg_start=60 ampeg_attack=0.125000000", gentle.read_text())
            self.assertTrue(gentle_data["settings"]["gentle_attacks"]["enabled"])
            self.assertNotIn("ampeg_start=", wet.read_text())
            # The upper band reaches velocity 127 with MF samples. Excluding
            # the forte paths also excludes them from pedal and resonance banks.
            self.assertIn("lovel=57 hivel=127", capped.read_text())
            self.assertNotIn("close-forte-", capped.read_text())
            self.assertNotIn("pedal-forte-", capped.read_text())
            self.assertEqual(capped.read_text().count("<region>"), 4*88*3)
            self.assertEqual(capped_data["settings"]["maximum_sample_dynamic"], "mezzoforte")
            self.assertTrue(capped_data["settings"]["resonance"]["enabled"])


if __name__ == "__main__":
    unittest.main()
