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


if __name__ == "__main__":
    unittest.main()
