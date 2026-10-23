"""Check actual sample selection and attack output in the pinned sfizz library.

MIDI event totals cannot detect a silent or wrongly selected sample zone.
These probes remove resonance so it cannot hide a missing main attack.
"""
import ctypes as c
import json
from pathlib import Path

import numpy as np

from bby_compose.production import ROOT, sha256
from continuous_profile import velocity_bounds


class Arg(c.Union):
    _fields_ = [('i', c.c_int32), ('h', c.c_int64), ('f', c.c_float),
                ('d', c.c_double), ('s', c.c_char_p)]


CALLBACK = c.CFUNCTYPE(None, c.c_void_p, c.c_int, c.c_char_p, c.c_char_p, c.POINTER(Arg))


class Sampler:
    def __init__(self):
        self.library = ROOT / '.tools/sfizz/lib/libsfizz.so'
        self.lib = c.CDLL(str(self.library))
        p, i = c.c_void_p, c.c_int
        signatures = {
            'create_synth': ([], p), 'free': ([p], None),
            'create_client': ([p], p), 'delete_client': ([p], None),
            'set_receive_callback': ([p, CALLBACK], None),
            'send_message': ([p, p, i, c.c_char_p, c.c_char_p, c.POINTER(Arg)], None),
            'set_sample_rate': ([p, c.c_float], None),
            'set_samples_per_block': ([p, i], None), 'set_num_voices': ([p, i], None),
            'enable_freewheeling': ([p], None),
            'load_string': ([p, c.c_char_p, c.c_char_p], c.c_bool),
            'get_num_regions': ([p], i), 'get_num_active_voices': ([p], i),
            'send_note_on': ([p, i, i, i], None), 'all_sound_off': ([p], None),
            'render_block': ([p, c.POINTER(c.POINTER(c.c_float)), i, i], None),
        }
        for name, (args, result) in signatures.items():
            function = getattr(self.lib, 'sfizz_' + name)
            function.argtypes, function.restype = args, result
            setattr(self, name, function)
        self.synth = self.create_synth()
        self.client = self.create_client(None)
        if not self.synth or not self.client:
            raise RuntimeError('Cannot allocate sampler probe')
        self.replies = {}

        @CALLBACK
        def receive(data, delay, path, signature, args):
            self.replies[path.decode()] = [getattr(args[j], chr(t))
                                          for j, t in enumerate(signature)]
        self.callback = receive
        self.set_receive_callback(self.client, receive)
        self.set_num_voices(self.synth, 512)
        self.set_sample_rate(self.synth, 48000)
        self.set_samples_per_block(self.synth, 512)
        self.enable_freewheeling(self.synth)
        self.buffer = np.zeros((2, 512), dtype=np.float32)
        self.channels = (c.POINTER(c.c_float) * 2)(
            *[row.ctypes.data_as(c.POINTER(c.c_float)) for row in self.buffer])

    def load(self, path, text):
        if not self.load_string(self.synth, str(path).encode(), text.encode()):
            raise ValueError(f'Cannot load probe instrument: {path}')

    def query(self, path):
        self.replies.pop(path, None)
        self.send_message(self.synth, self.client, 0, path.encode(), b'', None)
        if path not in self.replies:
            raise ValueError(f'No sampler response for {path}')
        return self.replies[path]

    def render(self):
        self.render_block(self.synth, self.channels, 2, 512)
        if not np.isfinite(self.buffer).all():
            raise ValueError('Nonfinite sampler output')
        return float(np.max(np.abs(self.buffer)))

    def close(self):
        self.delete_client(self.client)
        self.free(self.synth)


def validate_profile(sfz, destination):
    manifest = json.loads(sfz.with_name('manifest.json').read_text())
    sampler = Sampler()
    rows = []
    try:
        # Exercise both MIDI extremes and every intermediate integer. Query the
        # engine's actual trigger values instead of reimplementing its rounding.
        synthetic = []
        for v in range(1, 128):
            lo, hi = velocity_bounds(v)
            synthetic.append(f'<region> sample=*sine key=60 lovel={lo:g} hivel={hi:g}')
        sampler.load(sfz, '\n'.join(synthetic))
        normalized = []
        for v in range(1, 128):
            sampler.send_note_on(sampler.synth, 0, 60, v)
            if sampler.get_num_active_voices(sampler.synth) != v:
                raise ValueError(f'Boundary probe does not trigger exactly one zone at velocity {v}')
            normalized.append(sampler.query(f'/voice{v-1}/trigger_value')[0])
        for v in range(1, 128):
            lo, hi = sampler.query(f'/region{v-1}/vel_range')
            selected = [i+1 for i, x in enumerate(normalized) if lo <= x <= hi]
            if selected != [v]:
                raise ValueError(f'Boundary probe for {v} selects {selected}')

        # The generated profile has one main group followed by resonance.
        # Keep the actual main definitions, removing only the second group.
        main = sfz.read_text().split('<group> lovel=1 hivel=127', 1)[0]
        sampler.load(sfz, main)
        if sampler.get_num_regions(sampler.synth) != len(manifest['samples']):
            raise ValueError('Main-bank region count differs from manifest')
        for index, sample in enumerate(manifest['samples']):
            key, velocity = sample['key'], sample['velocity']
            lo, hi = sampler.query(f'/region{index}/vel_range')
            selected = [i+1 for i, x in enumerate(normalized) if lo <= x <= hi]
            actual_file = Path(sampler.query(f'/region{index}/sample')[0].decode())
            expected_file = sfz.parent / sample['file']
            if selected != [velocity] or actual_file != expected_file:
                raise ValueError(f'Wrong sample zone for {key}/{velocity}: {selected}, {actual_file}')
            sampler.all_sound_off(sampler.synth)
            sampler.render()
            sampler.send_note_on(sampler.synth, 0, key, velocity)
            voices = sampler.get_num_active_voices(sampler.synth)
            peak = max(sampler.render() for _ in range(10))
            if voices != 1 or peak <= 1e-7:
                raise ValueError(f'Missing/duplicate main attack for {key}/{velocity}: {voices} voices, peak {peak}')
            rows.append(dict(key=key, velocity=velocity, voices=voices, attack_peak=peak,
                             parsed_velocity_range=[lo, hi], sample=sample['file']))
    finally:
        sampler.close()
    result = dict(sfz_sha256=sha256(sfz), sfizz_binary_sha256=sha256(sampler.library),
                  all_127_velocity_boundaries_pass=True, main_pairs_tested=len(rows),
                  missing_or_duplicate_main_attacks=0, wrong_sample_zones=0,
                  resonance_removed_for_probe=True, probe_frames=5120, sample_rate=48000,
                  minimum_attack_peak=min(row['attack_peak'] for row in rows),
                  scope='Actual sfizz triggering and finite nonzero attack output; not a listening review',
                  pairs=rows)
    destination.write_text(json.dumps(result, indent=2)+'\n')
    print(f'Validated {len(rows)} real main attacks and all 127 velocity boundaries', flush=True)
    return {k: v for k, v in result.items() if k != 'pairs'}
