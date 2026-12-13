"""Engrave Signal and Answer and play the MIDI clock on the A1 studio piano."""
import ctypes as c
import os
from pathlib import Path

import mido
import numpy as np

from bby_compose.a1_piano import encode, instrument, stereo_room
from bby_compose.cli import compile_midi, events, run, tool
from bby_compose.production import ROOT

SCORE = Path(__file__).with_name('bby_a1_signal.ly').resolve()
TV = ROOT / 'bkp/space-battleship-yamato/opening-106.ly'
WORK = ROOT / 'build/bby_a1_signal-three-statements-v2'
OUTPUT = WORK / 'bby_a1-signal-and-answer.wav'
RATE, BLOCK = 48000, 512
# bby_compose.cli.events expresses time in 48 ticks per quarter.
BEAT, BAR = 48, 192
TV_OFFSET = 31 * BEAT


def in_tenor(tick):
    return 147 * BAR + 3 * BEAT <= tick < 157 * BAR


def tempos(midi):
    tick = 0
    for msg in mido.merge_tracks(midi.tracks):
        tick += msg.time
        if msg.type == 'set_tempo':
            yield tick * BEAT / midi.ticks_per_beat, msg.tempo


# Deliberate A1 turns in the two returns. Bar and offset map to the sounding
# key and articulated length. These are checks, never inputs to playback.
TURNS = {
    62: {(65, 144): (63, 18),                                   # D, Eb, C
         (72, 36): (60, 6), (72, 48): (60, 12),                 # five Cs
         (73, 24): (67, 12),                                    # F, G, F
         (74, 0): (60, 24), (74, 24): (60, 12), (74, 120): (63, 18)},
    134: {(153, 120): (56, 12), (153, 144): (60, 42),          # F, F, Ab, C
          (155, 72): (53, 18)},                                 # F, F, F
}


def check_themes(midi, reference, upper_notes):
    """Read the top note of the designated hand, including its articulated length."""
    tv = events(reference)
    clock = [(t + TV_OFFSET, tempo) for t, tempo in tempos(reference)]
    actual = [(t, tempo) for t, tempo in tempos(midi) if t < 57 * BAR]
    # At 120 BPM the 31 quarters before the TV lead-in take exactly 15.5 s.
    if len(clock) != 51 or [(0, 500000), *clock] != actual:
        raise ValueError('The first statement has lost the TV tempo map')

    for channel, pickup, transpose in [(1, 18, 12), (0, 18, 24), (0, 62, 12), (0, 134, 24)]:
        offset = (pickup - 10) * BAR - BEAT  # TV has a one-quarter lead-in.
        line = {t + offset: (key + (0 if in_tenor(t + offset) else transpose), length)
                for ch, t, key, length, _ in tv if ch == channel}
        if len(line) != (43 if channel else 106):
            raise ValueError('Check the TV score and its lead channels')
        for (bar, pos), note in TURNS.get(pickup, {}).items():
            line[(bar - 1) * BAR + pos] = note
        expected = sorted((t, key, d) for t, (key, d) in line.items())
        played = sorted((t, key, length) for (hand, t), (key, length) in upper_notes.items()
                        if hand == int(in_tenor(t)) and expected[0][0] <= t <= expected[-1][0])
        if played != expected:
            missing = sorted(set(expected) - set(played))
            extra = sorted(set(played) - set(expected))
            raise ValueError(f'Check bar {pickup} statement, missing {missing[:3]}, extra {extra[:3]}')
        print(f'Bar {int(expected[0][0]//BAR)+1}: {len(played)} verified lead notes')
    print(f'TV tempo events matched: {len(clock)}')


def touch(hand, tick, key, top, velocity):
    """Shape phrases and balance the hands exclusively through velocity."""
    bar, pos = divmod(tick, BAR)
    bar = int(bar) + 1
    value = np.interp(velocity, [55, 69, 77, 86, 95, 101, 121, 127],
                      [28, 43, 53, 65, 76, 82, 93, 98])
    if key != top:
        value *= .76 if hand == 0 or in_tenor(tick) else .88
    if in_tenor(tick):
        value *= 1.10 if hand else (.92 if bar == 157 and pos >= 96 else .55)
    elif 58 <= bar <= 61 or 120 <= bar <= 133:
        # Let the hand with the five taps cut through the running notes.
        if 120 <= bar <= 123:
            taps = (bar % 2) ^ int(pos >= 96)
            value *= 1.08 if hand == taps else .82
        else:
            value *= 1.02 if pos % BEAT == 0 else .88
    elif hand:
        if bar <= 8 or 48 <= bar <= 49:
            value *= .67
        elif 18 <= bar <= 23:
            value *= .75 if pos % BEAT == 0 else .54
        elif 28 <= bar <= 32:
            value *= .67 if pos % BEAT == 0 else .51
        elif 62 <= bar <= 76:
            value *= .77 if pos % BEAT == 0 else .66
        elif 112 <= bar <= 117:
            value *= .62
        else:
            value *= .85 if pos % 96 == 0 else .71
    elif bar <= 7:
        value *= 1.18 if pos % BEAT == 0 else 1.04
    elif bar in (18, 62, 134) and pos >= 144:
        value *= 1.08
    elif 18 <= bar <= 27 or 62 <= bar <= 71 or 134 <= bar <= 143:
        # The second departure grows into G. Leave air after the name.
        first = 18 if bar < 62 else 62 if bar < 134 else 134
        value *= [.95, 1.04, .92, 1.0, 1.10, .98, 1.06, 1., .96, .9][bar - first]
    # Let the march start lightly, and carry the fade down to the edge of
    # audibility. The low recollection is the last quiet point before the runs.
    value *= np.interp(bar + pos / BAR,
                       [27, 28, 32, 33, 38, 40, 50, 54, 57, 58, 61, 62,
                        97, 98, 102, 109, 112, 117, 120, 124, 128],
                       [1, .77, .82, .9, .85, 1, 1, .77, .45, .85, .92, 1,
                        1, .76, .85, .98, .73, .78, .87, .93, 1])
    if bar == 173:
        value *= {0: 1., 12: .92, 24: .96, 48: 1., 72: 1.08}[pos]
    return min(127, max(1, round(value)))


def prepare():
    run([tool('lilypond'), '-dno-point-and-click', '-o', WORK / 'signal', SCORE],
        WORK / 'signal.lilypond.log')
    compile_midi(TV, WORK / 'tv.midi')
    midi = mido.MidiFile(WORK / 'signal.midi')
    if sum(m.time for m in mido.merge_tracks(midi.tracks)) != 173 * 4 * midi.ticks_per_beat:
        raise ValueError('Expected 173 bars')
    top, held = {}, {}
    spans = [0, 0]
    notes = events(midi)
    for hand, tick, key, length, _ in sorted(notes, key=lambda n: n[1]):
        if hand not in (0, 1) or not 21 <= key <= 108:
            raise ValueError(f'Unexpected piano event {hand}, {tick}, {key}')
        held = {k: (h, end) for k, (h, end) in held.items() if end > tick}
        for other, (h, _) in held.items():
            if key == other or (h != hand and (hand == 0) != (key > other)):
                raise ValueError(f'Overlapping keys or crossed hands at bar {int(tick//BAR)+1}')
            if h == hand:
                spans[h] = max(spans[h], abs(key - other))
        held[key] = hand, tick + length
        top[hand, tick] = max(top.get((hand, tick), (0, 0)), (key, length))
    if max(spans) > 12:
        raise ValueError(f'Check simultaneous hand spans {spans}')
    print(f'{len(notes)} strikes, widest reaches {spans} semitones')
    check_themes(midi, mido.MidiFile(WORK / 'tv.midi'), top)
    for track in midi.tracks:
        tick = 0
        for msg in track:
            tick += msg.time
            if msg.type == 'note_on' and msg.velocity:
                t = tick * BEAT / midi.ticks_per_beat
                msg.velocity = touch(msg.channel, t, msg.note, top[msg.channel, t][0], msg.velocity)
    midi.save(WORK / 'signal-performance.midi')
    return midi


def schedule(midi):
    """Accumulate integer tick × microsecond products, rounding only at the DAC rate."""
    elapsed, tempo = 0, 500000
    for msg in mido.merge_tracks(midi.tracks):
        elapsed += msg.time * tempo
        if msg.type == 'set_tempo':
            tempo = msg.tempo
        elif msg.type in ('note_on', 'note_off'):
            frame = round(elapsed * RATE / (midi.ticks_per_beat * 1_000_000))
            yield frame, msg.note, msg.velocity if msg.type == 'note_on' else 0


def render(piano, messages):
    """Feed both hands to one sfizz piano, preserving sub-block event offsets."""
    lib = c.CDLL(str(ROOT / '.tools/sfizz/lib/libsfizz.so'))
    p, i, fp = c.c_void_p, c.c_int, c.POINTER(c.c_float)
    signatures = {
        'create_synth': ([], p), 'free': ([p], None),
        'set_sample_rate': ([p, c.c_float], None), 'set_samples_per_block': ([p, i], None),
        'set_num_voices': ([p, i], None), 'set_preload_size': ([p, c.c_uint], None),
        'set_sample_quality': ([p, i, i], None), 'enable_freewheeling': ([p], None),
        'load_file': ([p, c.c_char_p], c.c_bool), 'get_num_regions': ([p], i),
        'get_unknown_opcodes': ([p], p), 'free_memory': ([p], None),
        'send_note_on': ([p, i, i, i], None), 'send_note_off': ([p, i, i, i], None),
        'render_block': ([p, c.POINTER(fp), i, i], None), 'get_num_active_voices': ([p], i),
    }
    for name, (args, result) in signatures.items():
        function = getattr(lib, 'sfizz_' + name)
        function.argtypes, function.restype = args, result
    synth = lib.sfizz_create_synth()
    if not synth:
        raise RuntimeError('Cannot create sfizz piano')
    try:
        lib.sfizz_set_sample_rate(synth, RATE)
        lib.sfizz_set_samples_per_block(synth, BLOCK)
        lib.sfizz_set_num_voices(synth, 512)
        lib.sfizz_set_preload_size(synth, 32768)
        lib.sfizz_set_sample_quality(synth, 1, 10)
        lib.sfizz_enable_freewheeling(synth)
        if not lib.sfizz_load_file(synth, bytes(piano)) or lib.sfizz_get_num_regions(synth) != 528:
            raise RuntimeError(f'Incomplete A1 instrument: {piano}')
        unknown = lib.sfizz_get_unknown_opcodes(synth)
        if unknown:
            opcodes = c.string_at(unknown)
            lib.sfizz_free_memory(unknown)
            if opcodes:
                raise RuntimeError(f'Unsupported SFZ commands: {opcodes!r}')

        buf = np.zeros((2, BLOCK), dtype=np.float32)
        channels = (fp * 2)(*[row.ctypes.data_as(fp) for row in buf])
        frames = messages[-1][0] + 4 * RATE
        out = np.empty((frames + (-frames % BLOCK), 2), dtype=np.float32)
        index = 0
        for start in range(0, len(out), BLOCK):
            while index < len(messages) and messages[index][0] < start + BLOCK:
                at, key, velocity = messages[index]
                send = lib.sfizz_send_note_on if velocity else lib.sfizz_send_note_off
                send(synth, at - start, key, velocity)
                index += 1
            lib.sfizz_render_block(synth, channels, 2, BLOCK)
            out[start:start + BLOCK] = buf.T
        if index != len(messages) or lib.sfizz_get_num_active_voices(synth):
            raise RuntimeError('Incomplete playback or unreleased piano voices')
        return out[:frames]
    finally:
        lib.sfizz_free(synth)


if __name__ == '__main__':
    midi = prepare()
    # A release at a repeated note's onset always precedes the new attack.
    messages = sorted(schedule(midi))
    # The solo score needs more separation between pp and ff than the
    # reference-guided Studio v6 master, especially at the hand exchange.
    piano = instrument(WORK / 'instrument', velocity_tracking=78)
    # The native sample loader writes thread-priority diagnostics to fd 2
    # for every strike on machines without realtime scheduling privileges.
    log = WORK / 'sfizz.log'
    print(f'Rendering the piano, sampler log at {log}', flush=True)
    with log.open('wb') as out, os.fdopen(os.dup(2), 'wb') as original:
        try:
            os.dup2(out.fileno(), 2)
            played = render(piano, messages)
        finally:
            os.dup2(original.fileno(), 2)
    encode(stereo_room(played, width=.50, wet=.235), OUTPUT, 'BBY A1 · Signal and Answer')
    print(f'{len(played) / RATE:.3f} s, {OUTPUT}')
