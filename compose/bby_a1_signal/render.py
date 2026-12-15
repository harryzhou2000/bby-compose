"""Engrave Signal and Answer and play the MIDI clock on the A1 studio piano."""
import ctypes as c
import json
import os
from pathlib import Path

import mido
import numpy as np

from bby_compose.a1_piano import encode, instrument, stereo_room
from bby_compose.cli import compile_midi, events, run, tool
from bby_compose.production import ROOT
from bby_compose.timing import curve_values
from bby_compose.yamato import SECOND_STATEMENT, check_instrumentals, onde_pitch, return_melody, theme

SCORE = Path(__file__).with_name('bby_a1_signal.ly').resolve()
A1 = ROOT / 'compose/bby_a1/bby_a1.performance.json'
TV = ROOT / 'compose/space-battleship-yamato/opening.ly'
WORK = ROOT / 'build/bby_a1_signal'
OUTPUT = ROOT / 'build/audio/bby_a1-signal-and-answer.wav'
RATE, BLOCK = 48000, 512
# bby_compose.cli.events expresses time in 48 ticks per quarter.
BEAT, BAR = 48, 192
TV_OFFSET = 31 * BEAT
RETURN = 192  # First bar of IV, corresponding to bar 145 in A1.
LAST = RETURN + 49
START = range(0, (LAST + 1) * BAR, BAR)
# Pedal spans in quarter notes. Leave the last beat of 11 dry for the
# trumpet turn. In 77 and 79 both hands change harmony on beat four.
PEDAL_GROUPS = {
    (2, 1): (11,),
    (2, 1, 1): (18, 19, 20, 21, 33, 34, 35, 45, 54, 59, 63, 64, 65, 67, 78, 93, 94,
                104, 109, 126, 153, 159, 167, 183, 187, 217),
    (2, 1, .5, .5): (9, 22, 36, 38, 51, 66, 80, 82, 116, 130, 132, 145),
    (1.5, .5, 2): (39, 58, 83, 90, 140),
    (1, 1, 2): (40, 44, 49, 84, 121, 138),
    (3, 1): (12, 77, 79, 112, 113, 114, 115, 117, 127, 129),
    (1, 1, 1, .5, .5): (124,),
    (1, 1, .5, .5, 1): (155,),
    (1.5, 1.5, .5, .5): (177,),
}
PEDAL_BY_BAR = {bar: group for group, bars in PEDAL_GROUPS.items() for bar in bars}
MARCH = (28, 29, 30, 31, 42, 43, 72, 73, 74, 75, 86, 87, 88)


def position(tick):
    bar, offset = divmod(tick, BAR)
    return int(bar) + 1, offset


def pedal_track(midi):
    """Catch bass notes after the attack and lift before a change of harmony."""
    track = mido.MidiTrack()
    track.name = 'Damper pedal'
    previous = 0
    # Scintillante uses the first edition's unpedalled articulation.
    for bar in range(9, len(START)):
        if bar in (192, 194, 195, 197, 213, 214, 240, LAST):
            continue
        if bar == 239:
            groups = (8,)  # Let the tonic ring through bar 240.
        elif 227 <= bar <= 235:
            groups = (1, 1, 1, 1)
        elif 160 <= bar <= 163:
            groups = (1, 1, 2) if bar % 2 else (2, 1, 1)
        elif bar in (168, 169, 176, 180):
            groups = (1.5, 1.5, 1)
        elif bar in (144, 149, 154, 157, 179, 182, 184, 185, 186, 188, 189, 190, 191):
            groups = (1, 1, 1, 1)
        elif bar in PEDAL_BY_BAR:
            groups = PEDAL_BY_BAR[bar]
        elif bar in (119, 120, 131, 142, 152, 156, 158, 175, 237):
            groups = (4,)
        elif bar in MARCH or bar in (15, 16, 23, 25, 27, 122, 123, 135, 136, 137, 148, 150, 164, 165, 170, 171, 174,
                                      193, 196, 198, 199, 200, 204, 207, 208, 210, 212, 216, 219, 221, 222, 225, 226):
            groups = (1, 1, 1, 1)
        elif (9 <= bar <= 12 or 17 <= bar <= 22 or 26 <= bar <= 27
              or 32 <= bar <= 41 or 47 <= bar <= 71 or 76 <= bar <= 110
              or 112 <= bar <= LAST):
            groups = (2, 2)
        else:
            continue
        start = START[bar-1]
        for beats in groups:
            end = start + int(beats * BEAT)
            if 160 <= bar <= 167 or 188 <= bar <= 190:
                lift = 12
            elif bar in MARCH or 227 <= bar <= 235:
                lift = 18  # Catch the march bass and let the offbeat go.
            elif bar in (77, 79) and beats == 3:
                lift = 9
            else:
                lift = 5
            for tick, value in [(start + 3, 127), (end - lift, 0)]:
                at = round(tick * midi.ticks_per_beat / BEAT)
                for ch in (0, 1):
                    track.append(mido.Message('control_change', channel=ch, control=64,
                                              value=value, time=at-previous))
                    previous = at
            start = end
    midi.tracks.append(track)


def tempos(midi):
    tick = 0
    for msg in mido.merge_tracks(midi.tracks):
        tick += msg.time
        if msg.type == 'set_tempo':
            yield tick * BEAT / midi.ticks_per_beat, msg.tempo


def check_themes(midi, reference, notes, top):
    """Check the melody independently from the arpeggios and the chord voicing."""
    tv = events(reference)
    clock = [(t + TV_OFFSET, tempo) for t, tempo in tempos(reference)]
    actual = [(t, tempo) for t, tempo in tempos(midi) if t < 57 * BAR]
    if len(clock) != 51 or [(0, 500000), *clock] != actual:
        raise ValueError('The first statement has lost the TV tempo map')

    leads = set()
    onde = []
    played = {(t, k): (hand, d) for hand, t, k, d, _ in notes}
    for channel, pickup, transpose in [(1, 18, 12), (0, 18, 24), (0, 62, 12), (0, 112, 12)]:
        offset = START[pickup-1] - 9 * BAR - BEAT  # TV has a one-quarter lead-in.
        line = {t + offset: (key + transpose, length)
                for ch, t, key, length, _ in tv if ch == channel}
        if len(line) != (43 if channel else 109):
            raise ValueError('Check the TV score and its lead channels')
        if pickup == 62:
            for (bar, pos), note in SECOND_STATEMENT.items():
                line[START[bar-1] + pos] = note
            if len(line) != 111:
                raise ValueError('Check the two five-note groups in II')
        if not channel:
            departure = START[pickup + 2]
            pitches = [line[departure + pos][0] - transpose for pos in (120, 144, 168, BAR)]
            if pitches != [50, 51, 48, 55]:
                raise ValueError(f'Expected D–E♭–C–G in bars {pickup+3}–{pickup+4}')
            ascent = START[pickup + 25]
            pitches = [line[ascent + pos][0] - transpose for pos in (0, 48, 96, 168)]
            if pitches != [48, 50, 51, 48]:
                raise ValueError(f'Expected C–D–E♭–C in bar {pickup+26}')
            # The two dotted turns must survive each transposition and handoff.
            for bar in (pickup + 11, pickup + 25):
                pitches = [line[START[bar-1] + pos][0] - transpose for pos in (0, 36, 48)]
                if pitches != [53, 55, 53]:
                    raise ValueError(f'Expected F–G–F at bar {bar}')
        left = 0
        for index, (t, (key, d)) in enumerate(sorted(line.items())):
            # In III either hand can sound the tune, and the pedal sustains it
            # after a finger has left to play the next group of sixteenths.
            if pickup == 112:
                key = onde_pitch(index, key - transpose)
            note = played.get((t, key))
            if note is None or (pickup != 112 and top.get((0, t)) != (key, d)):
                raise ValueError(f'Check key {key} at bar and offset {position(t)}')
            if pickup == 112:
                onde.append((key, note[0]))
            left += note[0]
            leads.add((t, key))
        print(f'Bar {position(min(line))[0]}: {len(line)} verified lead notes, {left} in the left hand')
    print(f'TV tempo events matched: {len(clock)}')
    # Use the verified hand and actual octave in the offline player's chart.
    (WORK / 'onde-notes.json').write_text(json.dumps(onde) + '\n')
    return leads


def check_prelude(notes):
    """The first edition's falling sextuplet and five bass taps frame the opening."""
    right, left = [sorted((t, k) for h, t, k, _, _ in notes if h == hand and t < START[8])
                   for hand in (0, 1)]
    descent = [(144 + 8 * i, k) for i, k in enumerate((91, 87, 84, 79, 75, 72))]
    taps = [(START[3] + pos, 43) for pos in (96, 108, 120, 144, 168)]
    if (len(right), len(left)) != (104, 37) or right[:6] != descent or not set(taps) <= set(left):
        raise ValueError('Check the first-edition prelude, bars 1–8')
    print(f'Scintillante: {len(right)} right and {len(left)} left hand attacks')


def a1_return(midi, notes, song, top):
    """Recover the LMMS touch at shared attacks. Check the tune in both registers."""
    tracks = json.loads(A1.read_text())['tracks']
    closing = {}
    start = START[RETURN - 1]
    for hand, track in enumerate(tracks[:2]):
        curve = curve_values(track['initial_volume'], track['volume'], 194 * BAR)
        for n in track['notes']:
            t = n['tick']
            if t >= START[144]:
                closing[hand, start + t - START[144], n['pitch']] = (n['velocity'], curve[t])
    last = {(h, t, k) for h, t, k, _, _ in notes if t >= start}
    # In the middle twelve bars the left hand sings under a new counterpoint.
    voices = {}
    for h, t, k in closing:
        if h == int(START[214] <= t < START[226]):
            voices[h, t] = max(k, voices.get((h, t), 0))
    if len(voices) != 169 or len(closing) != 696:
        raise ValueError('The source A1 part or its hand assignment has changed')
    # The left hand now dips to E-flat between the Fs. In the final
    # ascent, fit both Fs and the title turn to A1's longer note values.
    tv = theme(song, 'song')
    voices[1, START[223] + 3 * BEAT] = next(k + 12 for t, k, _ in tv if t == 122.5)
    for _, beat, key in return_melody(tv):
        voices[0, beat * BEAT] = key
    for (h, t), k in voices.items():
        if top.get((h, t), (None,))[0] != k:
            raise ValueError(f'Check the A1 lead at {position(t)}, key {k}')
    # The seven-note bass link before the tenor and the final taps belong to A1.
    for h, t, k in closing:
        if (START[213] <= t < START[214] or t >= START[LAST - 1]) and (h, t, k) not in last:
            raise ValueError(f'Check the A1 link or ending at {position(t)}, key {k}')
    clock = [(t, v) for t, v in tempos(midi) if t <= start]
    if clock[-1][1] != 60000000 // 144 or any(t > start for t, _ in tempos(midi)):
        raise ValueError('A1 return should stay at 144 bpm')
    print(f'IV: {len(voices)} lead attacks, {len(last & closing.keys())} of {len(closing)} A1 attacks retained')
    return closing


def sviluppo(hand, bar, pos, key, top):
    """Trade foreground between the two voices as the sixth changes hands."""
    level = np.interp(bar + pos / BAR,
                      [144, 145, 147, 148, 151, 152, 154, 156, 158, 160, 164, 168, 171,
                       174.5, 175, 176, 178, 179, 180, 182, 183, 184, 186, 188, 191, 191.5],
                      [55, 48, 55, 57, 71, 54, 61, 71, 58, 57, 69, 85, 74,
                       88, 92, 42, 51, 55, 53, 71, 48, 49, 61, 72, 91, 42])
    accent = 1 if pos == 0 else .95 if pos % BEAT == 0 else .86
    if 160 <= bar <= 163:
        # Five taps in one hand, a running reply in the other.
        taps = (bar % 2 == hand) if pos >= 96 else (bar % 2 != hand)
        gain = .87 if taps else (.84 if pos % 48 == 0 else .59)
    elif bar in (145, 176, 177, 178):
        gain = 1.02 if hand else .76
    elif hand:
        if 152 <= bar <= 159:
            gain = .74 if pos == 0 else .52 if pos % 48 == 0 else .44
        elif 168 <= bar <= 173:
            gain = .84 if pos % 96 == 0 else .64 if pos % 48 == 0 else .49
        elif 184 <= bar <= 191:
            gain = .79 if pos % 96 == 0 else .56
        else:
            gain = .82 if pos % 96 == 0 else .65
    else:
        gain = .81 if bar in (164, 165, 166, 170, 172, 182, 188, 189) else 1
        if 152 <= bar <= 159 or bar in (168, 169, 171):
            accent = 1 if pos in (0, 72, 144) else .84
    # Bring out the short quotations even when a chord or a roll surrounds them.
    if hand and ((bar in (144, 149, 154, 179, 184) and pos >= 96)
                 or (bar == 155 and 80 <= pos <= 128)
                 or (bar == 157 and 96 <= pos <= 144)):
        gain, accent = (.70 if 154 <= bar <= 157 else .83), .96
    elif not hand and bar == 171 and pos in (0, 48, 96, 144) and key <= 75:
        gain, accent = .84, 1
    elif not hand and bar in (162, 163, 182) and (bar == 182 or pos % 96 >= 48):
        gain = .85
    elif key != top:
        gain *= .82 if hand else .65
    return round(level * gain * accent)


def ritorno(hand, bar, pos, key, top, original):
    """Shape the A1 return around the octave calls, tenor and closing rolls."""
    phrase = np.interp(bar + pos / BAR,
                       [192, 194, 195, 197, 199, 201, 203, 204.6, 206, 209, 211, 213,
                        214, 215, 218, 220, 222, 224, 226, 227, 231, 233, 235, 237, 239, 241],
                       [80, 72, 82, 75, 66, 77, 64, 55, 68, 62, 75, 66,
                        49, 77, 69, 63, 66, 71, 83, 74, 81, 86, 88, 84, 98, 80])
    source = phrase
    if original:
        v, volume = original
        source = v * (volume / 78) ** .86
    tenor = 215 <= bar <= 226
    if hand == int(tenor):
        # Sing out of the octave. The sixth beneath the held notes is an echo.
        if (bar in (201, 202, 203) or bar == 238) and pos:
            return round(phrase * .55)
        strength = .7 * phrase + .3 * source
        if key != top:
            strength *= .70
        elif pos == 0:
            strength += 4
        elif pos % BEAT:
            strength *= .9
        if bar in (194, 197, 200, 206, 208, 210) and key >= 82:
            strength *= .83
        elif bar == 213 and pos:
            strength *= .78
        elif bar == 226 and pos >= 96:
            strength *= .88 if pos % BEAT == 0 else .73
        if bar == LAST:
            strength *= {0: 1.12, 12: .74, 24: .87, 48: .93, 72: 1.18}[pos]
    elif tenor:
        strength = phrase * (.62 if pos % BEAT == 0 else .51)
        if bar == 226:
            strength *= 1.14
    elif bar == 214:
        strength = 52 + pos / 12
    elif bar == LAST:
        strength = {0: 87, 12: 54, 24: 65, 48: 74, 72: 93}[pos]
    else:
        # The alternating low Gs and the three last rolls retain A1's weight.
        strength = .48 * source + .52 * phrase
        if 237 <= bar <= 240:
            strength *= 1.03 if pos == 0 else .76 if pos % BEAT == 0 else .64
        elif bar in (192, 195) and pos < 96:
            strength *= .94 if pos % BEAT == 0 else .77 if key < 40 else .63
        else:
            strength *= .86 if pos == 0 else .73 if pos % BEAT == 0 else .57
    return min(119, round(strength))


def waves(tick, key, melody):
    """Keep the tune in the middle of one continuous movement across both hands."""
    bar, pos = position(tick)
    swell = np.interp(bar + pos / BAR, [112, 113, 118, 121, 122, 127, 131, 135, 136, 142, 144],
                      [.72, .84, .95, .78, .9, 1.06, .89, 1.08, .90, 1.1, .66])
    if melody:
        value = 85 if pos % BEAT == 0 else 78
        if key < 55:
            value += 4
        elif key <= 62:
            value += 9
        elif key >= 77:
            value -= 8
    elif key <= 48 and pos % (2 * BEAT) == 0:
        value = 74 if key <= 41 else 57
        if bar in (122, 124) and pos == 2 * BEAT:
            value -= 13
    else:
        value = 43 if key < 60 else 33
        value += (4, -4, 0, -2)[int(pos // 12) % 4]
    return round(value * swell)


def fanfara(hand, bar, pos, key, top, melody, value):
    """Pass the long high G down through the inner part to the two pickups."""
    if bar == 16:
        strength = np.interp(pos, [0, 48, 96, 132, 168], [85, 79, 76, 72, 85])
        return round(strength * (1 if melody else .62 if hand else .56))
    if bar < 19:
        if melody:
            if bar == 17:
                return 86
            return 57 if pos == 144 else 62
        fall = np.interp(bar + pos / BAR, [17, 17.5, 18, 18.75], [52, 48, 42, 33])
        return round(fall * (1 if not hand or pos == 0 else .82 if pos % BEAT == 0 else .62))

    phrase = np.interp(bar + pos / BAR,
                       [19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 30, 31.5, 32.6,
                        33, 34, 35.5, 37, 38, 40.25, 42, 44, 46, 47, 48, 50],
                       [66, 58, 65, 72, 62, 74, 69, 62, 53, 60, 64, 72, 57,
                        70, 64, 75, 56, 60, 80, 64, 68, 84, 78, 70, 54])
    if melody:
        pulse = 3 if pos == 0 else -3 if pos % BEAT else 0
        if bar in (28, 30, 42) and 0 < pos < 96:
            pulse -= 4
        return round(phrase * .8 + value * .2 + pulse)
    if not hand:
        # A moving inner line gets more weight than a chord beneath the tune.
        return round(phrase * (.65 if key == top else .50 if key >= 60 else .43))
    if bar in MARCH:
        weight = .70 if pos == 0 else .58 if pos % BEAT == 0 else .38
    elif bar == 24:
        weight = .57 if pos % 96 == 0 else .46
    elif bar in (46, 47):
        weight = .58 if pos % 96 == 0 else .38
    else:
        weight = .73 if pos == 0 else .59 if pos == 96 else .52 if pos % BEAT == 0 else .44
    return round(phrase * weight * (1 if key == top else .87))


def con_moto(hand, bar, pos, key, top, melody, value):
    """Weight the foot of each octave and leave space around the tenor."""
    phrase = np.interp(bar + pos / BAR,
                       [62, 63, 64, 66, 67, 68, 70, 72, 75, 76.6, 77, 78, 79, 81,
                        82, 84, 85.9, 86, 88, 90, 92, 94, 96, 98],
                       [53, 66, 59, 72, 65, 74, 62, 60, 67, 54, 67, 59, 70, 56,
                        58, 77, 55, 61, 66, 79, 67, 64, 59, 40])
    if melody:
        # Keep the extra Cs articulated. Give their last, rising pair direction.
        pulse = 3 if pos == 0 else -3 if pos % BEAT else 0
        if bar in (72, 74, 86):
            pulse += -4 if 0 < pos < 2 * BEAT else 3 if pos > 2 * BEAT else 0
        if bar in (77, 79) and pos == 120:
            pulse = 1
        return round(.82 * phrase + .18 * value + pulse + (8 if key <= 62 else 0))
    if not hand:
        if bar >= 94 and key == top:
            return round(phrase + (3 if pos == 0 else -2))
        return round(.48 * phrase + (3 if key == top else 0))
    # The octave roots take the stronger sample layer. Keep the upper
    # notes of the chord quieter, especially under C4 and the repeated Gs.
    if bar in (77, 79) and pos in (120, 144):
        return round(phrase * (.55 if key == top else .44))
    if 77 <= bar <= 83 or bar >= 94:
        weight = .76 if pos == 0 else .59 if pos == 96 else .48 if pos % BEAT == 0 else .41
        if pos == 0 and key < top:
            weight = .87 if top - key == 12 else .58
        return min(59, round(phrase * weight))
    if top - key == 12:
        weight = .94 if pos == 0 else .85
    elif key <= 43 and key == top:
        weight = .73 if pos % 96 == 0 else .53
    elif key == top:
        weight = .69 if pos == 0 else .63 if pos % BEAT == 0 else .48
    else:
        weight = .54 if pos % BEAT == 0 else .43
    if key < 36:
        # Give the lowest roots weight without masking the middle of the chord.
        weight -= .06
    return min(72, round(phrase * weight))


def touch(hand, tick, key, top, velocity, leads, closing):
    """Shape the melody, the broken chords and each change of register."""
    bar, pos = position(tick)
    melody = (tick, key) in leads
    if 112 <= bar <= 143:
        return waves(tick, key, melody)
    if 144 <= bar < RETURN:
        return sviluppo(hand, bar, pos, key, top)
    if bar >= RETURN:
        return ritorno(hand, bar, pos, key, top, closing.get((hand, tick, key)))

    value = np.interp(velocity, [55, 69, 77, 86, 95, 101, 121, 127],
                      [28, 43, 53, 65, 76, 82, 93, 98])
    if bar <= 8:
        # Restore the first edition's chord balance and ease off in bar 8.
        if key != top:
            value *= .79 if hand == 0 else .88
        if hand:
            value *= .69
        elif bar <= 7:
            value *= 1.20 if pos % BEAT == 0 else 1.06
        return min(127, max(1, round(value)))
    if bar <= 15:
        if melody:
            return round(np.clip(value * 1.07 + (4 if pos % BEAT == 0 else 0), 76 if key == 67 else 69, 99))
        if not hand:
            return round(value * (.69 if key != top else .71))
        value *= .82 if pos % (2 * BEAT) == 0 else .7
        return round(value * (1 if key == top else .90))
    if bar <= 49:
        return fanfara(hand, bar, pos, key, top, melody, value)
    if 62 <= bar <= 97:
        return con_moto(hand, bar, pos, key, top, melody, value)
    if key != top:
        value *= .76 if hand == 0 else .88
    if hand:
        if 50 <= bar <= 61:
            value *= .76 if pos % 96 == 0 else .60 if pos % BEAT == 0 else .50
        elif 98 <= bar <= 111:
            value *= .70 if pos % 96 == 0 else .50
        else:
            value *= .85 if pos % 96 == 0 else .71
    elif 98 <= bar <= 111:
        value *= 1.13

    value *= np.interp(bar + pos / BAR,
                       [50, 55, 58, 62, 65, 71, 77, 96, 98, 102, 109, 112],
                       [1, .90, .98, 1.02, 1.09, .97, 1, 1, .86, .96, 1, .88])
    return min(127, max(1, round(value)))


def prepare():
    WORK.mkdir(exist_ok=True, parents=True)
    run([tool('lilypond'), '-dno-point-and-click', '-o', WORK / 'signal', SCORE],
        WORK / 'signal.lilypond.log')
    compile_midi(TV, WORK / 'tv.midi')
    midi = mido.MidiFile(WORK / 'signal.midi')
    if sum(m.time for m in mido.merge_tracks(midi.tracks)) != START[-1] * midi.ticks_per_beat // BEAT:
        raise ValueError(f'Expected {LAST} bars in 4/4')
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
                if abs(key - other) > 12:
                    raise ValueError(f'Check hand span at bar {position(tick)[0]}')
                spans[h] = max(spans[h], abs(key - other))
        held[key] = hand, tick + length
        top[hand, tick] = max(top.get((hand, tick), (0, 0)), (key, length))
    print(f'{len(notes)} strikes, widest reaches {spans} semitones')
    song = mido.MidiFile(WORK / 'tv.midi')
    check_instrumentals(song, TV.parent / 'melodies', WORK)
    leads = check_themes(midi, song, notes, top)
    check_prelude(notes)
    closing = a1_return(midi, notes, song, top)
    for track in midi.tracks:
        tick = 0
        for msg in track:
            tick += msg.time
            if msg.type == 'note_on' and msg.velocity:
                t = tick * BEAT / midi.ticks_per_beat
                msg.velocity = touch(msg.channel, t, msg.note, top[msg.channel, t][0],
                                     msg.velocity, leads, closing)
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


def excerpts(midi):
    """Cut the piano excerpts from the master at their score barlines."""
    clock = list(tempos(midi))

    def seconds(bar):
        end = START[bar - 1]
        total = 0
        for (start, tempo), (stop, _) in zip(clock, clock[1:] + [(end, None)]):
            if start >= end:
                break
            total += (min(end, stop) - start) * tempo
        return total / (BEAT * 1_000_000)

    for name, title, bar, stop in [
        ('con-moto', 'II. Con moto', 62, 98),
        ('onde', 'III. Onde', 112, 144),
        ('through-return', 'From the end of Onde through Ritorno', 140, None),
        ('development', 'Sviluppo', 144, RETURN),
        ('come-in-a1', 'IV. Ritorno', RETURN, None),
    ]:
        start = seconds(bar) - .06
        fades = ['afade=t=in:st=0:d=0.055']
        cmd = ['ffmpeg', '-nostdin', '-v', 'error', '-y', '-ss', f'{start:.6f}', '-i', OUTPUT]
        if stop is not None:
            length = seconds(stop) - start
            cmd.extend(['-t', f'{length:.6f}'])
            fades.append(f'afade=t=out:st={length - .35:.6f}:d=0.35')
        run([*cmd, '-af', ','.join(fades), '-c:a', 'libmp3lame', '-b:a', '320k',
             '-metadata', f'title=Signal and Answer · {title}', WORK / f'{name}.mp3'],
            WORK / f'{name}.ffmpeg.log')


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
    excerpts(midi)
    print(f'{len(played) / RATE:.3f} s, {OUTPUT}')
