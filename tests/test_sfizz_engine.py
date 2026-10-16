"""Native regression for voices whose initial delay ends on a processing boundary."""
import ctypes as c
import os
from pathlib import Path
import tempfile
import unittest

import numpy as np
import soundfile as sf

ROOT = Path(__file__).resolve().parents[1]
LIBRARY = Path(os.environ.get('BBY_SFIZZ_LIBRARY', ROOT/'.tools/sfizz/lib/libsfizz.so'))


@unittest.skipUnless(LIBRARY.is_file(), 'project-local sfizz not built')
class SfizzEngineTests(unittest.TestCase):
    def test_delayed_note_releases_at_chunk_boundaries_and_sample_end(self):
        lib = c.CDLL(str(LIBRARY.resolve()))
        lib.sfizz_create_synth.restype = c.c_void_p
        signatures = {
            'sfizz_free': [c.c_void_p],
            'sfizz_load_file': [c.c_void_p, c.c_char_p],
            'sfizz_set_sample_rate': [c.c_void_p, c.c_float],
            'sfizz_set_samples_per_block': [c.c_void_p, c.c_int],
            'sfizz_enable_freewheeling': [c.c_void_p],
            'sfizz_send_note_on': [c.c_void_p, c.c_int, c.c_int, c.c_int],
            'sfizz_send_note_off': [c.c_void_p, c.c_int, c.c_int, c.c_int],
            'sfizz_render_block': [c.c_void_p, c.POINTER(c.POINTER(c.c_float)), c.c_int, c.c_int],
            'sfizz_get_num_active_voices': [c.c_void_p],
        }
        for name, arguments in signatures.items():
            getattr(lib, name).argtypes = arguments
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            # Nonzero final sample makes a stranded voice observable as DC.
            sf.write(root/'sample.wav', np.full((24000, 2), .25), 48000, subtype='PCM_16')
            instrument = root/'test.sfz'
            instrument.write_text('<region> sample=sample.wav key=60 loop_mode=no_loop '
                                  'ampeg_attack=0.08 ampeg_release=1.2')
            for offset in (0, 1, 63, 64, 127, 128, 255, 256, 511):
                with self.subTest(offset=offset):
                    synth = lib.sfizz_create_synth()
                    try:
                        lib.sfizz_set_sample_rate(synth, 48000)
                        lib.sfizz_set_samples_per_block(synth, 512)
                        lib.sfizz_enable_freewheeling(synth)
                        self.assertTrue(lib.sfizz_load_file(synth, str(instrument).encode()))
                        audio = np.zeros((2, 512), dtype=np.float32)
                        channels = (c.POINTER(c.c_float)*2)(
                            *[a.ctypes.data_as(c.POINTER(c.c_float)) for a in audio])
                        lib.sfizz_send_note_on(synth, offset, 60, 61)
                        # Overlapping unisons can deliver the older note's off
                        # at exactly the new voice's start within this block.
                        lib.sfizz_send_note_off(synth, offset, 60, 0)
                        for block in range(400):
                            lib.sfizz_render_block(synth, channels, 2, 512)
                        self.assertEqual(lib.sfizz_get_num_active_voices(synth), 0)
                        self.assertEqual(float(np.max(np.abs(audio))), 0.)
                    finally:
                        lib.sfizz_free(synth)


if __name__ == '__main__':
    unittest.main()
