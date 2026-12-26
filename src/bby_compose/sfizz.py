"""Direct, offline stereo playback on the project-local sfizz C API."""
from contextlib import contextmanager
import ctypes as c
import os
from pathlib import Path

import numpy as np

from .production import ROOT

LIBRARY = ROOT / '.tools/sfizz/lib/libsfizz.so'
RATE, BLOCK, VOICES = 48000, 512, 512


def load_library(path=LIBRARY):
    lib = c.CDLL(os.fspath(Path(path).resolve()))
    p, i, fp = c.c_void_p, c.c_int, c.POINTER(c.c_float)
    signatures = {
        'create_synth': ([], p), 'free': ([p], None),
        'set_sample_rate': ([p, c.c_float], None), 'set_samples_per_block': ([p, i], None),
        'set_num_voices': ([p, i], None), 'set_preload_size': ([p, c.c_uint], None),
        'set_sample_quality': ([p, i, i], None), 'enable_freewheeling': ([p], None),
        'load_file': ([p, c.c_char_p], c.c_bool), 'get_num_regions': ([p], i),
        'get_num_preloaded_samples': ([p], c.c_size_t),
        'get_unknown_opcodes': ([p], p), 'free_memory': ([p], None),
        'send_bpm_tempo': ([p, i, c.c_float], None),
        'send_cc': ([p, i, i, i], None), 'send_pitch_wheel': ([p, i, i], None),
        'send_channel_aftertouch': ([p, i, i], None), 'send_poly_aftertouch': ([p, i, i, i], None),
        'send_note_on': ([p, i, i, i], None), 'send_note_off': ([p, i, i, i], None),
        'render_block': ([p, c.POINTER(fp), i, i], None), 'get_num_active_voices': ([p], i),
    }
    for name, (args, result) in signatures.items():
        fn = getattr(lib, 'sfizz_' + name)
        fn.argtypes, fn.restype = args, result
    return lib


@contextmanager
def sampler(lib, patch, *, block_size=BLOCK):
    """Own one synth, including during partial setup and failed renders."""
    synth = lib.sfizz_create_synth()
    if not synth:
        raise RuntimeError(f'Cannot allocate sfizz for {patch}')
    try:
        lib.sfizz_set_sample_rate(synth, RATE)
        lib.sfizz_set_samples_per_block(synth, block_size)
        lib.sfizz_set_num_voices(synth, VOICES)
        lib.sfizz_set_preload_size(synth, 32768)
        lib.sfizz_set_sample_quality(synth, 1, 10)
        lib.sfizz_enable_freewheeling(synth)
        if not lib.sfizz_load_file(synth, os.fsencode(patch)):
            raise ValueError(f'Cannot load SFZ: {patch}')
        regions = lib.sfizz_get_num_regions(synth)
        preloaded = lib.sfizz_get_num_preloaded_samples(synth)
        if not regions or not preloaded:
            raise ValueError(f'No sampled regions in {patch}')
        ptr = lib.sfizz_get_unknown_opcodes(synth)
        try:
            unknown = c.string_at(ptr).decode() if ptr else ''
        finally:
            if ptr:
                lib.sfizz_free_memory(ptr)
        # VPO uses this display label on e.g. its snare and cymbal groups.
        if unknown and unknown != 'group_label':
            raise ValueError(f'Unsupported opcodes in {patch}: {unknown}')
        yield Sampler(lib, synth, regions, preloaded, unknown, block_size)
    finally:
        lib.sfizz_free(synth)


class Sampler:
    def __init__(self, lib, synth, regions, preloaded, unknown, block_size=BLOCK):
        self.lib = lib
        self.synth = synth
        self.info = dict(regions=regions, preloaded=preloaded, ignored_opcodes=[unknown] if unknown else [])
        self.buffer = np.empty((2, block_size), dtype=np.float32)
        fp = c.POINTER(c.c_float)
        self.channels = (fp * 2)(*[row.ctypes.data_as(fp) for row in self.buffer])

    @property
    def voices(self):
        return self.lib.sfizz_get_num_active_voices(self.synth)

    def send(self, offset, msg):
        lib, s = self.lib, self.synth
        if msg.type == 'note_on' and msg.velocity:
            lib.sfizz_send_note_on(s, offset, msg.note, msg.velocity)
        elif msg.type in ('note_off', 'note_on'):
            lib.sfizz_send_note_off(s, offset, msg.note, msg.velocity)
        elif msg.type == 'control_change':
            lib.sfizz_send_cc(s, offset, msg.control, msg.value)
        elif msg.type == 'pitchwheel':
            lib.sfizz_send_pitch_wheel(s, offset, msg.pitch)
        elif msg.type == 'aftertouch':
            lib.sfizz_send_channel_aftertouch(s, offset, msg.value)
        elif msg.type == 'polytouch':
            lib.sfizz_send_poly_aftertouch(s, offset, msg.note, msg.value)
        elif msg.type == 'set_tempo':
            lib.sfizz_send_bpm_tempo(s, offset, 60000000 / msg.tempo)
        else:
            raise ValueError(f'Unhandled MIDI event: {msg}')

    def block(self):
        """Return a frames × channels view, valid until the next call."""
        self.lib.sfizz_render_block(self.synth, self.channels, 2, self.buffer.shape[1])
        return self.buffer.T
