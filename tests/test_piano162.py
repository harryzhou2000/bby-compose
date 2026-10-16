"""Synthetic chunk-level regressions for the private Piano in 162 converter."""
from pathlib import Path
import struct
import tempfile
import unittest

import numpy as np

from bby_compose.piano162 import chunks, mappings, read_ksf


def chunk(name, payload):
    return name.encode("ascii") + len(payload).to_bytes(4, "big") + payload


def ksf(samples=(0, 32767, -32768), *, start=0xFFFFFF, attributes=0x80,
        channels=1, bits=16, frames=None):
    frames = len(samples) if frames is None else frames
    pcm = b"".join(struct.pack(">h", sample) for sample in samples)
    info = (44100).to_bytes(4, "big") + bytes((attributes, 0, channels, bits))
    info += frames.to_bytes(4, "big") + pcm
    parameters = b"Synthetic KSF".ljust(16, b"\0") + b"\0" + start.to_bytes(3, "big")
    return chunk("SMD1", info) + chunk("SMP1", parameters)


def kmp_record(root, top, filename, *, gain=0):
    name = filename.encode("ascii").ljust(12, b"\0")
    return struct.pack("BBbbBB", root, top, 0, gain, 0, 0) + name


class Piano162Tests(unittest.TestCase):
    def test_read_ksf_decodes_big_endian_pcm_and_unset_or_explicit_start(self):
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "sample.KSF"
            path.write_bytes(ksf(start=0xFFFFFF))
            samples, rate, meta = read_ksf(path)
            np.testing.assert_array_equal(samples, np.array([0, 32767, -32768], dtype=np.int16))
            self.assertEqual(rate, 44100)
            self.assertEqual((meta["start"], meta["frames"], meta["attributes"]),
                             (0, 3, 0x80))
            self.assertEqual(meta["name"], "Synthetic KSF")

            path.write_bytes(ksf(start=2))
            _, _, meta = read_ksf(path)
            self.assertEqual(meta["start"], 2)

    def test_read_ksf_rejects_bad_sizes_formats_compression_loops_and_offsets(self):
        malformed = [
            (ksf(frames=4), "incomplete frame data"),
            (ksf(channels=2), "non-mono sample"),
            (ksf(bits=24), "non-16-bit sample"),
            (ksf(attributes=0x90), "compressed sample"),
            (ksf(attributes=0xC0), "looped sample"),
            (ksf(attributes=0x00), "missing no-loop flag"),
            (ksf(start=3), "offset at end of sample"),
        ]
        for data, description in malformed:
            with self.subTest(description=description), tempfile.TemporaryDirectory() as temporary:
                path = Path(temporary) / "bad.KSF"
                path.write_bytes(data)
                with self.assertRaises(ValueError):
                    read_ksf(path)

        with self.assertRaisesRegex(ValueError, "Invalid or duplicate"):
            chunks(chunk("SMD1", b"ok") + chunk("SMD1", b"again"))
        with self.assertRaisesRegex(ValueError, "Truncated"):
            chunks(chunk("SMD1", b"ok") + b"x")

    def test_mappings_handles_empty_key_ranges_and_signed_gain(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            path = root / "Piano.KMP"
            path.write_bytes(chunk("RLP1", b"".join((
                kmp_record(0, 20, "SKIPPEDSAMPL"),
                kmp_record(21, 21, "SAMPLE21.KSF", gain=-6),
                kmp_record(22, 127, "SKIPPEDSAMPL"),
            ))))

            result = mappings(path)

            self.assertEqual(list(result), [21])
            self.assertEqual(result[21]["path"], root / "Piano" / "SAMPLE21.KSF")
            self.assertEqual(result[21]["gain"], -6)

    def test_mappings_rejects_partial_region_records(self):
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / "bad.KMP"
            path.write_bytes(chunk("RLP1", b"partial"))
            with self.assertRaisesRegex(ValueError, "region table"):
                mappings(path)


if __name__ == "__main__":
    unittest.main()
