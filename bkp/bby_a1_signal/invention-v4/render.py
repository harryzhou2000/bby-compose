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
WORK = ROOT / 'build/bby_a1_signal-invention-v4'
OUTPUT = WORK / 'bby_a1-signal-and-answer.wav'
RATE, BLOCK = 48000, 512
# bby_compose.cli.events expresses time in 48 ticks per quarter.
BEAT, BAR = 48, 192
TV_OFFSET = 31 * BEAT
START = range(0, 192 * BAR, BAR)


def position(tick):
    bar, offset = divmod(tick, BAR)
    return int(bar) + 1, offset


def in_tenor(tick):
    return START[165] + 3 * BEAT <= tick < START[175]


def pedal_track(midi):
    """Catch the bass just after the attack, clearing before each change of harmony."""
    track = mido.MidiTrack()
    track.name = 'Damper pedal'
    previous = 0
    for bar in range(1, 192):
        if 112 <= bar <= 143:
            if 122 <= bar <= 125 or bar == 135:
                continue
            step = BEAT if bar in (114, 116, 117, 118, 127, 128, 129, 130, 134, 140) else 2 * BEAT
        elif bar in (151, 152):
            step = BAR
        elif (2 <= bar <= 3 or 5 <= bar <= 8 or 19 <= bar <= 23 or 25 <= bar <= 26
              or 33 <= bar <= 40 or 48 <= bar <= 71 or 76 <= bar <= 110
              or 144 <= bar <= 150 or 153 <= bar <= 157 or 159 <= bar <= 161
              or 167 <= bar <= 175 or 180 <= bar <= 183 or 188 <= bar <= 190):
            step = BAR // 2
        else:
            continue
        for start in range(START[bar-1], START[bar], step):
            for tick, value in [(start + 3, 127), (start + step - 5, 0)]:
                at = round(tick * midi.ticks_per_beat / BEAT)
                for ch in (0, 1):
                    track.append(mido.Message('control_change', channel=ch, control=64,
                                              value=value, time=at-previous))
                    previous = at
    midi.tracks.append(track)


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
    152: {(171, 120): (56, 12), (171, 144): (60, 42),          # F, F, Ab, C
          (173, 72): (53, 18)},                                 # F, F, F
}


def check_themes(midi, reference, upper_notes):
    """Read the top note of the designated hand, including its articulated length."""
    tv = events(reference)
    clock = [(t + TV_OFFSET, tempo) for t, tempo in tempos(reference)]
    actual = [(t, tempo) for t, tempo in tempos(midi) if t < 57 * BAR]
    # At 120 BPM the 31 quarters before the TV lead-in take exactly 15.5 s.
    if len(clock) != 51 or [(0, 500000), *clock] != actual:
        raise ValueError('The first statement has lost the TV tempo map')

    for channel, pickup, transpose in [(1, 18, 12), (0, 18, 24), (0, 62, 12),
                                       (0, 112, 24), (0, 152, 24)]:
        offset = START[pickup-1] - 9 * BAR - BEAT  # TV has a one-quarter lead-in.
        line = {t + offset: (key + (0 if in_tenor(t + offset) else transpose), length)
                for ch, t, key, length, _ in tv if ch == channel}
        if len(line) != (43 if channel else 106):
            raise ValueError('Check the TV score and its lead channels')
        for (bar, pos), note in TURNS.get(pickup, {}).items():
            line[START[bar-1] + pos] = note
        expected = sorted((t, key, d) for t, (key, d) in line.items())
        played = sorted((t, key, length) for (hand, t), (key, length) in upper_notes.items()
                        if hand == int(in_tenor(t)) and expected[0][0] <= t <= expected[-1][0])
        if pickup == 112:
            # The thumb can attack again while the soprano is held or resting.
            # Only the actual melody onsets should project above that counterline.
            soprano = {(t, key) for t, key, _ in expected}
            if any(t < at < t + length and note >= key
                   for t, key, length in expected for at, note, _ in played):
                raise ValueError('Inner voice crosses the sustained melody in III')
            played = [n for n in played if n[0] in line]
        if played != expected:
            missing = sorted(set(expected) - set(played))
            extra = sorted(set(played) - set(expected))
            raise ValueError(f'Check bar {pickup} statement, missing {missing[:3]}, extra {extra[:3]}')
        print(f'Bar {position(expected[0][0])[0]}: {len(played)} verified lead notes')
    print(f'TV tempo events matched: {len(clock)}')
    return soprano


def touch(hand, tick, key, top, velocity, soprano):
    """Shape the melody, the broken chords and each change of register."""
    bar, pos = position(tick)
    value = np.interp(velocity, [55, 69, 77, 86, 95, 101, 121, 127],
                      [28, 43, 53, 65, 76, 82, 93, 98])
    if key != top and not (hand == 0 and 112 <= bar <= 143):
        value *= .76 if hand == 0 or in_tenor(tick) else .88
    if in_tenor(tick):
        value *= 1.10 if hand else (.92 if bar == 175 and pos >= 96 else .55)
    elif 112 <= bar <= 143:
        if not hand:
            # Keep the middle voice beneath the held melody even when
            # the only new note at this instant belongs to the thumb.
            if (tick, key) in soprano:
                value *= 1.02 if 122 <= bar <= 130 else 1.13
            else:
                value *= .71 if 122 <= bar <= 125 else .77
        elif 113 <= bar <= 118:
            value *= .91 if pos % BEAT == 0 else .79
        elif 122 <= bar <= 125:
            value *= .74 if pos in (0, 72, 144) else .55
        elif 127 <= bar <= 130 or bar == 134:
            value *= .71 if pos % BEAT == 0 else .47
        else:
            value *= .81 if pos % 96 == 0 else .66
    elif hand:
        if bar <= 8 or 48 <= bar <= 49:
            value *= .67
        elif 18 <= bar <= 23:
            value *= .75 if pos % BEAT == 0 else .54
        elif 28 <= bar <= 32:
            value *= .67 if pos % BEAT == 0 else .51
        elif 50 <= bar <= 71 or 77 <= bar <= 97:
            value *= .76 if pos % 96 == 0 else .60 if pos % BEAT == 0 else .50
        elif 72 <= bar <= 76:
            value *= .78
        elif 98 <= bar <= 111:
            value *= .70 if pos % 96 == 0 else .50
        elif bar in (151, 152):
            value *= 1.05 if pos == 0 else .88
        else:
            value *= .85 if pos % 96 == 0 else .71
    elif bar <= 7:
        value *= 1.18 if pos % BEAT == 0 else 1.04
    elif bar in (18, 62, 152) and pos >= 144:
        value *= 1.10
    elif 18 <= bar <= 27 or 62 <= bar <= 71 or 152 <= bar <= 161:
        first = 18 if bar < 62 else 62 if bar < 152 else 152
        value *= [.95, 1.04, .92, 1.0, 1.10, .98, 1.06, 1., .96, .9][bar - first]
    elif 98 <= bar <= 111:
        value *= 1.13

    fraction = pos / (START[bar] - START[bar-1])
    value *= np.interp(bar + fraction,
                       [27, 28, 32, 33, 38, 40, 50, 55, 58, 62, 65, 71, 77, 96,
                        98, 102, 109, 112, 118, 122, 127, 134, 136, 141, 144, 148, 151],
                       [1, .77, .82, .9, .85, 1, 1, .90, .98, 1.02, 1.09, .97, 1, 1,
                        .86, .96, 1, .88, 1.02, .95, 1., 1.06, .9, 1.04, .92, .98, 1])
    if bar == 191:
        value *= {0: 1., 12: .92, 24: .96, 48: 1., 72: 1.08}[pos]
    return min(127, max(1, round(value)))


def prepare():
    WORK.mkdir(exist_ok=True, parents=True)
    run([tool('lilypond'), '-dno-point-and-click', '-o', WORK / 'signal', SCORE],
        WORK / 'signal.lilypond.log')
    compile_midi(TV, WORK / 'tv.midi')
    midi = mido.MidiFile(WORK / 'signal.midi')
    if sum(m.time for m in mido.merge_tracks(midi.tracks)) != START[-1] * midi.ticks_per_beat // BEAT:
        raise ValueError('Expected 191 bars in 4/4')
    top, held = {}, {}
    spans = [0, 0]
    notes = events(midi)
    for hand, tick, key, length, _ in sorted(notes, key=lambda n: n[1]):
        if hand not in (0, 1) or not 21 <= key <= 108:
            raise ValueError(f'Unexpected piano event {hand}, {tick}, {key}')
        held = {k: (h, end) for k, (h, end) in held.items() if end > tick}
        for other, (h, _) in held.items():
            if key == other or (h != hand and (hand == 0) != (key > other)):
                raise ValueError(f'Overlapping keys or crossed hands at bar {position(tick)[0]}')
            if h == hand:
                spans[h] = max(spans[h], abs(key - other))
        held[key] = hand, tick + length
        top[hand, tick] = max(top.get((hand, tick), (0, 0)), (key, length))
    if max(spans) > 12:
        raise ValueError(f'Check simultaneous hand spans {spans}')
    print(f'{len(notes)} strikes, widest reaches {spans} semitones')
    soprano = check_themes(midi, mido.MidiFile(WORK / 'tv.midi'), top)
    for track in midi.tracks:
        tick = 0
        for msg in track:
            tick += msg.time
            if msg.type == 'note_on' and msg.velocity:
                t = tick * BEAT / midi.ticks_per_beat
                msg.velocity = touch(msg.channel, t, msg.note, top[msg.channel, t][0],
                                     msg.velocity, soprano)
    pedal_track(midi)
    midi.save(WORK / 'signal-performance.midi')
    return midi


def schedule(midi):
    """Accumulate integer tick × microsecond products, rounding only at the DAC rate."""
    elapsed, tempo = 0, 500000
    for msg in mido.merge_tracks(midi.tracks):
        elapsed += msg.time * tempo
        if msg.type == 'set_tempo':
            tempo = msg.tempo
        elif msg.type == 'control_change' and msg.control == 64 and msg.channel == 0:
            # Both staves share the same physical damper pedal.
            yield round(elapsed * RATE / (midi.ticks_per_beat * 1_000_000)), -1, msg.value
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
        'send_cc': ([p, i, i, i], None),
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
                if key == -1:
                    lib.sfizz_send_cc(synth, at - start, 64, velocity)
                else:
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
    piano = instrument(WORK / 'instrument', velocity_tracking=78, sustain=True, resonance_db=-18)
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
    encode(stereo_room(played, width=.54, wet=.295), OUTPUT, 'BBY A1 · Signal and Answer')
    print(f'{len(played) / RATE:.3f} s, {OUTPUT}')
