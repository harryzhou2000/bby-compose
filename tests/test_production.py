"""Production-copy and mastering regressions using the canonical A1 project."""
from pathlib import Path
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET
import zlib

import numpy as np
import soundfile as sf

from bby_compose.lmms import extract
from bby_compose.production import finish, prepare, sha256


ROOT = Path(__file__).resolve().parents[1]
CANONICAL_A1 = ROOT / "BBY_A" / "bby_a1.mmpz"


def read_project(path):
    raw = path.read_bytes()
    xml = zlib.decompress(raw[4:]) if path.suffix == ".mmpz" else raw
    return ET.fromstring(xml)


def tracks_by_name(root):
    container = root.find("song/trackcontainer")
    return {
        track.get("name"): track
        for track in container.findall("track")
    }


def tracks_in_order(root):
    return root.findall("song/trackcontainer/track")


def musical_patterns(track):
    """Return raw pattern and note attributes, ignoring XML formatting."""
    return [
        (tuple(sorted(pattern.attrib.items())),
         tuple(tuple(sorted(note.attrib.items())) for note in pattern.findall("note")))
        for pattern in track.findall("pattern")
    ]


def connected_automation(track, object_id):
    return [
        (tuple(sorted(pattern.attrib.items())),
         tuple(tuple(sorted(obj.attrib.items())) for obj in pattern.findall("object")),
         tuple(tuple(sorted(point.attrib.items())) for point in pattern.findall("time")))
        for pattern in track.findall("automationpattern")
        if object_id in [obj.get("id") for obj in pattern.findall("object")]
    ]


class ProductionTests(unittest.TestCase):
    def test_prepare_preserves_a1_music_and_automation_while_replacing_plugins(self):
        with tempfile.TemporaryDirectory() as temporary:
            temporary = Path(temporary)
            sfz = temporary / "synthetic.sfz"
            sfz.write_text("<region> sample=synthetic.wav key=60\n")
            output = temporary / "production.mmp"

            source_digest = sha256(CANONICAL_A1)
            source_head = subprocess.check_output(
                ["git", "-C", str(CANONICAL_A1.parent), "rev-parse", "HEAD"], text=True
            ).strip()
            source_status = subprocess.check_output(
                ["git", "-C", str(CANONICAL_A1.parent), "status", "--porcelain=v1"], text=True
            )
            report = prepare(CANONICAL_A1, sfz, output)

            self.assertEqual(sha256(CANONICAL_A1), source_digest)
            self.assertEqual(
                subprocess.check_output(
                    ["git", "-C", str(CANONICAL_A1.parent), "rev-parse", "HEAD"], text=True
                ).strip(),
                source_head,
            )
            self.assertEqual(
                subprocess.check_output(
                    ["git", "-C", str(CANONICAL_A1.parent), "status", "--porcelain=v1"],
                    text=True,
                ),
                source_status,
            )
            self.assertEqual(report["source_sha256"], source_digest)
            self.assertTrue(report["musical_data_verified"])

            source_root = read_project(CANONICAL_A1)
            output_root = read_project(output)
            source_tracks = tracks_by_name(source_root)
            output_tracks = tracks_by_name(output_root)

            # Active piano tracks retain their complete raw pattern/note data.
            # A1 contains two tracks both named "Trial", one with only muted
            # patterns, so match retained tracks in their original order.
            source_active = [
                track for track in tracks_in_order(source_root)
                if track.get("type") == "0" and track.get("muted", "0") == "0"
                and any(pattern.get("muted", "0") == "0" and pattern.findall("note")
                        for pattern in track.findall("pattern"))
            ]
            output_melodic = [track for track in tracks_in_order(output_root)
                              if track.get("type") == "0"]
            self.assertEqual([track.get("name") for track in output_melodic],
                             [track.get("name") for track in source_active])
            self.assertEqual([musical_patterns(track) for track in output_melodic],
                             [musical_patterns(track) for track in source_active])
            self.assertEqual(report["notes"], sum(
                len(track["notes"]) for track in extract(CANONICAL_A1)["tracks"]
            ))

            # The left volume automation's target parameter keeps its identity,
            # and the automation object still references that same LMMS ID.
            source_left_vol = source_tracks["Left"].find("instrumenttrack/vol")
            output_left_vol = output_tracks["Left"].find("instrumenttrack/vol")
            self.assertIsNotNone(source_left_vol)
            self.assertEqual(output_left_vol.get("id"), source_left_vol.get("id"))
            self.assertEqual(
                connected_automation(source_tracks["LeftVol"], source_left_vol.get("id")),
                connected_automation(output_tracks["LeftVol"], output_left_vol.get("id")),
            )
            source_bpm = source_root.find("head/bpm")
            output_bpm = output_root.find("head/bpm")
            self.assertEqual(output_bpm.get("id"), source_bpm.get("id"))
            self.assertEqual(
                connected_automation(source_tracks["Automation track"], source_bpm.get("id")),
                connected_automation(output_tracks["Automation track"], output_bpm.get("id")),
            )

            # Every retained melodic track now points at the requested SFZ;
            # muted cello/violin strings and the muted NeoPiano are absent.
            expected_active = {"Right", "Left", "Trial"}
            self.assertEqual(set(report["active_tracks"]), expected_active)
            self.assertTrue({"Right Cello", "Left Violin", "NeoPiano"}.isdisjoint(output_tracks))
            output_container = output_root.find("song/trackcontainer")
            for track in output_container.findall("track"):
                if track.get("type") != "0":
                    continue
                instrument = track.find("instrumenttrack/instrument")
                self.assertIsNotNone(instrument, track.get("name"))
                self.assertEqual(instrument.get("name"), "bbysfizz", track.get("name"))
                plugin_state = instrument.find("bbysfizz")
                self.assertIsNotNone(plugin_state, track.get("name"))
                self.assertEqual(plugin_state.get("file"), str(sfz.resolve()))

    def test_finish_writes_constant_gain_pcm24_stereo(self):
        rate = 8000
        time = np.arange(rate, dtype=np.float32) / rate
        raw_audio = np.zeros((2 * rate, 2), dtype=np.float32)
        wave = np.sin(2 * np.pi * 440 * time)
        raw_audio[:2000, 0] = 0.1 * wave[:2000]
        raw_audio[:2000, 1] = 0.05 * wave[:2000]
        raw_audio[2000:4000, 0] = 0.5 * wave[2000:4000]
        raw_audio[2000:4000, 1] = 0.25 * wave[2000:4000]

        with tempfile.TemporaryDirectory() as temporary:
            temporary = Path(temporary)
            raw_path = temporary / "raw-float.wav"
            output_path = temporary / "master.wav"
            sf.write(raw_path, raw_audio, rate, subtype="FLOAT")

            report = finish(raw_path, output_path)

            audio, output_rate = sf.read(output_path, dtype="float64", always_2d=True)
            info = sf.info(output_path)
            self.assertEqual((output_rate, info.channels, info.subtype),
                             (rate, 2, "PCM_24"))
            self.assertTrue(np.isfinite(audio).all())
            self.assertAlmostEqual(float(np.max(np.abs(audio))), 10 ** (-1 / 20), places=5)
            self.assertLess(len(audio), len(raw_audio))  # trailing silence was trimmed

            # A single gain must preserve the source waveform and both channel
            # and dynamic ratios, within PCM 24-bit quantization error.
            usable = raw_audio[:4000].astype(np.float64)
            rendered = audio[:4000]
            gain = float(np.sum(usable * rendered) / np.sum(usable * usable))
            np.testing.assert_allclose(rendered, usable * gain, atol=2e-7, rtol=2e-6)
            source_dynamic_ratio = np.sqrt(np.mean(usable[2000:4000, 0] ** 2)) / np.sqrt(
                np.mean(usable[:2000, 0] ** 2)
            )
            output_dynamic_ratio = np.sqrt(np.mean(rendered[2000:4000, 0] ** 2)) / np.sqrt(
                np.mean(rendered[:2000, 0] ** 2)
            )
            self.assertAlmostEqual(output_dynamic_ratio, source_dynamic_ratio, places=5)
            self.assertAlmostEqual(report["peak_dbfs"], -1.0)
            self.assertEqual(report["channels"], 2)


if __name__ == "__main__":
    unittest.main()
