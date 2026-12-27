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
from bby_compose.yamato import (
    SECOND_STATEMENT, check_instrumentals, onde_pitch, passages, return_melody, theme,
)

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
    (2 / 3,) * 6: (24,),  # Clear each chromatic step under the sustained G.
    (1, 1, 1, 1): (20, 51, 68, 99, 100, 101),
    (2, 1, 1): (19, 21, 33, 34, 35, 45, 50, 54, 55, 59, 65, 67, 74,
                104, 109, 126, 131, 153, 159, 167, 183, 187, 205, 207, 209, 212, 217),
    (1.5, 1.5, 1): (206, 208, 210, 211, 218, 223),
    (1, 1, 1): (194, 197),
    (2, 1, .5, .5): (9, 22, 36, 38, 80, 116, 118, 130, 132, 145),
    (3, .5, .5): (66, 82),
    (1.5, .5, 2): (39, 58, 75, 83, 90, 140),
    (1, 1, 2): (40, 44, 49, 84, 88, 121, 138),
    (3, 1): (12, 62, 63, 64, 77, 78, 79, 81, 93, 94, 112, 113, 114, 115, 117, 127, 129),
    (4,): (72, 85, 86, 92, 95, 97, 119, 120, 142, 152, 156, 158, 175, 237),
    (.5,): (16,),  # Keep the drum strokes dry. Catch the last G.
    (.5, 2): (73, 87),
    (1, 1, 1, .5, .5): (124,),
    (1, 1, .5, .5, 1): (155,),
    (1.5, 1.5, .5, .5): (177,),
    (2, .5, .5, 1): (144, 179, 184),  # Separate D from E-flat in the bass.
}
PEDAL_BY_BAR = {bar: group for group, bars in PEDAL_GROUPS.items() for bar in bars}
MARCH = (17, 18, 28, 29, 30, 31, 42, 43)


def position(tick):
    bar, offset = divmod(tick, BAR)
    return int(bar) + 1, offset


# In the piano edition, clear the passing notes under the held melody.
REPLY_PEDAL = {
    22: (1, .5, .5, 1, .5, .5),
    26: (1, 1, 1, 1),
    38: (2, .5, .5, .5, .5),
    41: (1, .5, .5, 1, 1),
}
# An inner note can be the highest new attack under a held melody.
# Taper the falling answers, and lean into the two ascending pickups.
# Each pair gives the tick within the bar and a fraction of normal touch.
REPLY_TOUCH = {
    22: {48: .90, 72: .80, 96: .70},
    26: {72: .71, 96: .90, 120: .84, 144: .78, 168: .71},
    27: {48: .78, 72: .71, 96: .90, 120: .84},
    32: {48: .85, 84: .65, 96: .85},
    38: {96: .67, 108: .73, 120: .80, 132: .86},
    41: {48: .90, 72: .80, 96: .70},
    45: {144: .72, 168: .84},
    47: {48: .78, 144: .70},
}


def pedal_track(midi, *, solo=True):
    """Catch bass notes after the attack and lift before a change of harmony."""
    track = mido.MidiTrack()
    track.name = 'Pedals'
    changes = []
    # Scintillante uses the first edition's unpedalled articulation.
    for bar in range(9, len(START)):
        if bar in (213, 214, 240, LAST):
            continue
        if solo and bar in REPLY_PEDAL:
            groups = REPLY_PEDAL[bar]
        elif bar == 239:
            groups = (8,)  # Let the tonic ring through bar 240.
        elif 227 <= bar <= 235:
            groups = (1, 1, 1, 1)
        elif 160 <= bar <= 163:
            # Keep the repeated taps clear of the running sixteenths.
            groups = (1, 1, 1, .5, .5) if bar % 2 else (.5, .5, 1, 1, 1)
        elif bar in (168, 169, 176, 180):
            groups = (1.5, 1.5, 1)
        elif bar in (149, 154, 157, 182, 185, 186, 188, 189, 190, 191):
            groups = (1, 1, 1, 1)
        elif bar in PEDAL_BY_BAR:
            groups = PEDAL_BY_BAR[bar]
        elif bar in MARCH or bar in (23, 25, 27, 122, 123, 135, 136, 137, 148, 150, 164, 165, 170, 171, 174,
                                      193, 196, 198, 199, 200, 204, 216, 219, 221, 222, 224, 225, 226):
            groups = (1, 1, 1, 1)
        elif (9 <= bar <= 12 or 17 <= bar <= 22 or 26 <= bar <= 27
              or 32 <= bar <= 41 or 47 <= bar <= 71 or 76 <= bar <= 110
              or 112 <= bar <= LAST):
            groups = (2, 2)
        else:
            continue
        start = START[bar-1]
        if bar in (192, 195):
            # Catch the end of the low tremolo and then the C octave.
            start += BEAT
            groups = (1, 2)
        elif bar == 16:
            start += 168
        elif bar in (73, 87):
            # F and D have left the keys by tick 32. Catch just the B-flat
            # octave and its fifth with the middle pedal before G enters at 36.
            changes.extend([(start + 34, 66, 127), (start + BAR - 5, 66, 0)])
            start += 72
        for beats in groups:
            end = start + int(beats * BEAT)
            if 62 <= bar <= 97:
                # Change late under the tenor. Leave air before the high D–B-flat.
                lift = 9 if bar in (77, 79) and beats == 3 else 2
            elif bar == 24:
                lift = 6
            elif bar == 17:
                lift = 6 if (start // BEAT) % 2 == 0 else 15
            elif 160 <= bar <= 167 or 188 <= bar <= 190:
                lift = 8 if beats == .5 else 12
            elif bar in (194, 197):
                lift = 15
            elif 205 <= bar <= 212:
                lift = 9 if beats >= 1.5 else 6
            elif 227 <= bar <= 234:
                lift = 8
            elif bar in MARCH or bar == 235:
                lift = 18  # Catch the march bass and let the offbeat go.
            else:
                lift = 5
            changes.extend([(start + 3, 64, 127), (end - lift, 64, 0)])
            start = end
    previous = 0
    for tick, control, value in sorted(changes):
        at = round(tick * midi.ticks_per_beat / BEAT)
        for ch in (0, 1):
            track.append(mido.Message('control_change', channel=ch, control=control,
                                      value=value, time=at-previous))
            previous = at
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
        if len(line) != (56 if channel else 109):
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


def inner_marches(closing, tv):
    """Read A1's march rhythm from the chords, including the fifth C both times."""
    # Sounding lengths at 48 ticks per beat. The left hand releases each
    # note into the roll. The third C starts a sixteenth-note turn and
    # LilyPond shortens the eighth at the end of a slur to 21 ticks.
    left_lengths = {
        205: (24, 21, 12, 24, 24, 24, 48, 24, 21, 24, 24, 24, 24, 48),
        209: (24, 21, 12, 24, 24, 24, 48, 48, 24, 24, 24, 24, 24),
    }
    phrases = {name: [k for beat, k, _ in tv if first <= beat < last]
               for name, first, last in passages('song')}
    for name, bar, target_hand, shift in [('First march', 205, 1, 0), ('March answer', 209, 1, 12),
                                          ('March reprise', 227, 0, 12)]:
        # The bottom note of each A1 right-hand chord carries the pitch
        # class. Leave out the short high replies on beat four.
        chords = {}
        for hand, t, k in closing:
            measure, offset = position(t)
            if hand or not bar <= measure < bar + 4:
                continue
            if measure in (206, 208, 210) and offset >= 3 * BEAT:
                continue
            chords[t] = min(k, chords.get(t, k))
        pitches = phrases[name]
        if bar in (205, 209):
            pitches.insert(4, pitches[0])
        end = START[bar - 1] + 4 * BAR
        if bar == 209:
            # Hand the last G to the right at the start of the run.
            pitches, resolution = pitches[:-1], pitches[-1]
        times = sorted(chords)
        lengths = left_lengths.get(bar)
        if lengths is None:
            # In the reprise the right thumb holds through to the next note.
            lengths = [stop - t for t, stop in zip(times, times[1:] + [end])]
        for t, pitch, length in zip(times, pitches, lengths, strict=True):
            if chords[t] % 12 != pitch % 12:
                raise ValueError(f'A1 and the song disagree at {position(t)}')
            yield target_hand, t, pitch + shift, length
        if bar == 209:
            yield 0, end, resolution + shift, None


def a1_return(midi, notes, song, top):
    """Follow A1's outer voices, then the inside of the three marches."""
    tracks = json.loads(A1.read_text())['tracks']
    closing = {}
    start = START[RETURN - 1]
    for hand, track in enumerate(tracks[:2]):
        curve = curve_values(track['initial_volume'], track['volume'], 194 * BAR)
        for n in track['notes']:
            t = n['tick']
            if t >= START[144]:
                closing[hand, start + t - START[144], n['pitch']] = (n['velocity'], curve[t])
    last = {(h, t, k): length for h, t, k, length, _ in notes if t >= start}
    # In the middle twelve bars the left hand sings under a new counterpoint.
    voices = {}
    for h, t, k in closing:
        if h == int(START[214] <= t < START[226]):
            voices[h, t] = max(k, voices.get((h, t), 0))
    if len(voices) != 169 or len(closing) != 696:
        raise ValueError('The source A1 part or its hand assignment has changed')
    tv = theme(song, 'song')
    # Split A1's held G into the two pickups in the song. Keep the
    # arrival of C on A1's beat three in both phrases.
    for bar, beat in [(215, 96), (218, 104)]:
        first, second, arrival = [k for t, k, _ in tv if beat <= t <= beat + 1]
        start_tick = START[bar - 1]
        if (voices[1, start_tick], voices[1, start_tick + 2 * BEAT]) != (first, arrival):
            raise ValueError(f'Check the A1 pickup and arrival in bar {bar}')
        voices[1, start_tick + BEAT] = second
    # Dip to E-flat between the Fs. In the final ascent fit both Fs and
    # the title turn to A1's longer note values.
    voices[1, START[223] + 3 * BEAT] = next(k + 12 for t, k, _ in tv if t == 122.5)
    for _, beat, key in return_melody(tv):
        voices[0, beat * BEAT] = key
    inner = set()
    for h, t, k, duration in inner_marches(closing, tv):
        # The short G at the start of the run also has an upper D,
        # checked with the outer voices.
        if duration is not None:
            del voices[0, t]
        if (h, t, k) not in last or (duration is not None and last[h, t, k] != duration):
            raise ValueError(f'Check the inner march at {position(t)}, hand {h}, key {k}')
        inner.add((t, k))
    for (h, t), k in voices.items():
        if top.get((h, t), (None,))[0] != k:
            raise ValueError(f'Check the A1 lead at {position(t)}, key {k}')
        if h and START[214] <= t < START[225]:
            inner.add((t, k))
    # The seven-note bass link before the tenor and the final taps belong to A1.
    for h, t, k in closing:
        if (START[213] <= t < START[214] or t >= START[LAST - 1]) and (h, t, k) not in last:
            raise ValueError(f'Check the A1 link or ending at {position(t)}, key {k}')
    clock = [(t, v) for t, v in tempos(midi) if t <= start]
    if clock[-1][1] != 60000000 // 144 or any(t > start for t, _ in tempos(midi)):
        raise ValueError('A1 return should stay at 144 bpm')
    outer = sum((t, k) not in inner for (_, t), k in voices.items())
    print(f'IV: {outer} outer and {len(inner)} inner attacks, '
          f'{len(last.keys() & closing.keys())} of {len(closing)} A1 attacks retained')
    return closing, inner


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
        if taps:
            # The two sixteenths lead to three eighths. Let the fifth
            # strike hand off the pulse to the rising answer.
            gain = {0: .96, 12: .80, 24: .92, 48: .89, 72: 1.04}.get(pos, .83)
        else:
            gain = .84 if pos % 48 == 0 else .59
    elif bar in (145, 176, 177, 178):
        gain = 1.02 if hand else .76
    elif hand:
        if 152 <= bar <= 159:
            gain = .74 if pos == 0 else .52 if pos % 48 == 0 else .44
        elif 168 <= bar <= 173:
            # Phrase the roll in the same 3+3+2 groups as the chords.
            gain = .85 if pos == 0 else .71 if pos in (72, 144) else .57 if pos % 48 == 0 else .46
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
        gain, accent = .91, 1
    elif not hand and bar in (162, 163, 182) and (bar == 182 or pos % 96 >= 48):
        gain = .85
    elif key != top:
        gain *= .82 if hand else .65
    return round(level * gain * accent)


def ritorno(hand, bar, pos, key, top, original, inner, octave):
    """Bring the march out of the bass into the thumb, then the soprano."""
    # Keep the last sixteenths of 204 light up to the first C octave.
    phrase = np.interp(bar + pos / BAR,
                       [192, 194, 195, 197, 199, 201, 203, 204.6, 204.95, 205, 206, 207, 209, 211, 213,
                        214, 215, 218, 220, 222, 224, 226, 227, 231, 233, 235, 237, 239, 241],
                       [77, 68, 79, 71, 63, 71, 56, 48, 52.5, 64, 70, 72, 63, 70, 67,
                        49, 69, 68, 62, 66, 70, 80, 63, 77, 84, 89, 83, 98, 80])
    if 205 <= bar <= 212:
        # Lean into the fifth C. The two close Cs stay distinct under
        # the held right-hand note, even on the sixteenth-note turn.
        pulse = pos % BEAT == 0
        if inner:
            if bar in (205, 209):
                return round(phrase * .90 + {0: 3, 72: -5, 96: 0, 144: 1}[pos])
            return round(phrase * (.90 if pulse else .82) + (3 if pos == 0 else 0))
        if hand:
            return round(phrase * (.86 if pos == 0 else .60 if pulse else .48))
        if octave:
            return round(phrase * (.79 if pulse else .73))
        if bar in (206, 208, 210) and pos >= 144:
            return round(phrase * (.54 if pos == 144 else .45))
        if key != top:
            return round(phrase * .52)
        return round(phrase * (.72 if pulse else .59))
    if bar == 213 and pos == 0:
        return round(phrase * (.94 if inner else .76))
    if bar == 214:
        return round(48 + pos / 12 if hand else phrase * .6)
    if 215 <= bar <= 226:
        # G–G–C sits inside the right-hand fifth and at the top of
        # the left hand. Keep the moving notes between beats lighter.
        if hand:
            if bar == 226:
                return round(phrase * (.84 if key == top and pos % BEAT == 0 else .58))
            if inner:
                return round(phrase * (.95 if pos == 0 else .89))
            return round(phrase * (.86 if pos == 0 and key <= 48 else .54))
        if octave:
            return round(phrase * (.80 if pos == 0 else .77))
        strength = phrase * (.68 if pos % BEAT == 0 else .54)
        if bar in (218, 219, 223):
            strength = phrase * (.70 if key == top and (pos % BEAT == 0 or pos == 72) else .47)
        elif bar == 217 and pos == 24:
            strength = phrase * .74
        elif bar == 226:
            strength *= np.interp(pos, [0, 96, 168], [1.17, 1, .8])
        return round(strength)
    if 227 <= bar <= 230:
        if inner:
            return round(phrase + (4 if pos == 0 else -3 if pos % BEAT else 0))
        if not hand:
            return round(phrase * (.9 if pos % BEAT == 0 else .8))
        return round(phrase * (.86 if pos % 96 == 0 else .62 if pos % BEAT == 0 else .5))
    source = phrase
    if original:
        v, volume = original
        source = v * (volume / 78) ** .86
    if not hand:
        # Sing out of the octave. The sixth beneath the held notes is an echo.
        if bar in (201, 202, 203, 234, 237, 238) and pos:
            return round(phrase * .55)
        if 231 <= bar <= 233 and key < (77 if bar == 233 else 72):
            return round(phrase * .63)
        if bar in (193, 196) and pos == 72:
            return round(phrase * .49)
        strength = .7 * phrase + .3 * source
        if key != top:
            strength *= .70
        elif pos == 0:
            strength += 4
        elif pos % BEAT:
            strength *= .9
        if bar in (194, 197, 200) and pos:
            strength *= np.interp(pos, [48, 96, 144, 180], [.8, .92, .78, .64])
        elif bar == 213 and pos:
            strength *= .78
        if bar == LAST:
            strength *= {0: 1.12, 12: .74, 24: .87, 48: .93, 72: 1.18}[pos]
    elif bar == LAST:
        strength = {0: 87, 12: 54, 24: 65, 48: 74, 72: 93}[pos]
    else:
        # The alternating low Gs and the three last rolls retain A1's weight.
        strength = .48 * source + .52 * phrase
        if 237 <= bar <= 240:
            strength *= .94 if pos == 0 else .76 if pos % BEAT == 0 else .64
            if bar in (237, 238) and pos == 168:
                strength *= .76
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
        if bar in (122, 124, 136) and key in (60, 72):
            value += 4
        if bar in (123, 137) and pos in (36, 96, 120, 144):
            value += 6
        if key < 55:
            value += 4
        elif key <= 62:
            value += 9
        elif key >= 77:
            value -= 8
    elif key <= 48 and pos % (2 * BEAT) == 0:
        value = 68 if key <= 41 else 52
        if bar in (122, 124) and pos == 2 * BEAT:
            value -= 13
    else:
        value = 41 if key < 60 else 33
        value += (4, -4, 0, -2)[int(pos // 12) % 4]
        # G–C–D and D–F–G answer the left thumb in the second half of the bar.
        if bar in (136, 137) and pos in (96, 108, 120):
            value = {96: 47, 108: 41, 120: 45 if bar == 136 else 51}[pos]
        elif bar in (124, 127, 131, 136, 137, 138) and pos >= 72 and key >= 72:
            value -= 5
    return round(value * swell)


def fanfara(hand, bar, pos, key, top, melody, value):
    """Let the march spring from the held G and keep it moving into the pickup."""
    if hand and bar in (15, 16):
        # Weight the kick at G2. The snare moves from two light taps in
        # bar 15 to a sharp answer under the F in each of the first two calls.
        pulse = {0: 82, 12: 67 if bar == 15 else 74, 24: 64, 48: 73, 60: 77, 72: 61,
                 96: 84, 120: 56, 132: 80, 156: 74, 168: 77}
        if key == 31:
            return round(pulse[pos] * .84)
        return pulse[pos] if key in (43, top) else round(pulse[pos] * .78)
    if bar in (15, 16):
        if bar == 16 and pos in (36, 42, 84, 90):
            return 30 if key == 92 else 27
        if bar == 15 and pos >= 132:
            return 87 if melody else round(np.interp(pos, [132, 162, 186], [47, 55, 62]))
        # Let each call grow towards its third note. The concert octave
        # carries the tune, with lighter reinforcement an octave above.
        strength = {0: 84, 12: 77, 24: 93, 48: 81, 60: 76, 72: 94,
                    96: 82, 108: 78, 120: 89, 132: 90, 156: 78, 168: 95}
        return round(strength[pos] * .78) if melody else strength[pos]
    if bar < 19:
        if melody:
            if bar == 17:
                return 86
            return 64 if pos == 144 else 70
        if not hand:
            # Let the inner part descend under the high G. Release C
            # before the two offbeat chords and the first two pickups.
            if bar == 17:
                return (58, 52, 49, 52)[int(pos // BEAT)]
            return 55 if pos == 0 else 43 if key == top else 36
        beat = int(pos // BEAT)
        bass = (75, 63, 69, 60) if bar == 17 else (62, 53, 49, 41)
        if pos % BEAT:
            return 42 if bar == 17 else 35
        return round(bass[beat] * (.82 if key >= 43 else 1))

    phrase = np.interp(bar + pos / BAR,
                       [19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 30, 31.5, 32.6,
                        33, 34, 35.5, 37, 38, 40.25, 42, 44, 46, 47, 48, 50],
                       [68, 62, 66, 72, 62, 74, 69, 62, 53, 62, 66, 72, 57,
                        70, 64, 75, 56, 60, 80, 64, 68, 84, 78, 70, 54])
    if melody:
        pulse = 3 if pos == 0 else -3 if pos % BEAT else 0
        if bar in (28, 30, 42) and 0 < pos < 96:
            pulse -= 4
        return round(phrase * .8 + value * .2 + pulse)
    if not hand:
        # A moving inner line gets more weight than a chord beneath the tune.
        if bar == 20:
            return round(phrase * (.68 if pos == 0 else .65))
        if bar == 24:
            swell = np.interp(pos, [0, 160], [.92, 1.18])
            base = .52 if pos == 0 else .65 if key == top else .50
            return round(phrase * base * swell)
        if bar in (19, 21, 28, 30, 42) and pos == 0:
            return round(phrase * .59)
        return round(phrase * (.65 if key == top else .50 if key >= 60 else .43))
    if bar in MARCH:
        weight = .70 if pos == 0 else .58 if pos % BEAT == 0 else .38
    elif bar == 24:
        weight = np.interp(pos, [0, 160], [.52, .68]) + (.04 if pos % 96 == 0 else 0)
    elif bar in (46, 47):
        weight = .64 if pos % 96 == 0 else .48 if pos % BEAT == 0 else .39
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
        # Carry the tenor above the low roots, especially the two
        # quiet pickups and the run of repeated Cs.
        if bar in (62, 64) and pos >= 144:
            pulse += 5 if pos == 144 else 9
        if bar in (72, 74, 86) and key == 60:
            pulse += 4
        return round(.82 * phrase + .18 * value + pulse + (11 if key <= 62 else 0))
    if not hand:
        if bar >= 94 and key == top:
            return round(phrase + (3 if pos == 0 else -2))
        if bar == 68:
            return round(phrase * .65)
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
    if bar in (70, 71) and pos in (48, 72, 144) and key == top:
        return round(phrase * .79)
    if top - key == 12:
        weight = .94 if pos == 0 else .85
    elif key <= 43 and key == top:
        weight = .73 if pos % 96 == 0 else .53
    elif key == top:
        weight = .69 if pos == 0 else .63 if pos % BEAT == 0 else .48
    else:
        weight = .54 if pos % BEAT == 0 else .43
    if bar in (72, 73, 74, 75, 86, 87, 88) and 0 < pos < 144 and key != top and top - key < 12:
        weight *= .86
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
        # Only the actual notes doubling the tenor get the extra weight.
        octave = not hand and 205 <= bar <= 225 and (tick, key - 12) in leads
        return ritorno(hand, bar, pos, key, top, closing.get((hand, tick, key)), melody, octave)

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
    if bar <= 14:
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
    if 50 <= bar <= 61:
        # A single arc from the high answer into the low Gs of II.
        phrase = np.interp(bar + pos / BAR, [50, 51, 52, 53, 54, 56, 58, 59.5, 60, 61, 62],
                           [65, 61, 56, 53, 60, 48, 56, 64, 57, 60, 44])
        if hand:
            return round(phrase * (.80 if pos == 0 else .62 if pos % 96 == 0 else .49))
        return round(phrase * (.61 if key != top else .94 if pos % BEAT else 1))
    if 98 <= bar <= 111:
        # One breath across the ties, with a smaller reply before the last B-flat.
        phrase = np.interp(bar + pos / BAR,
                           [98, 99, 100, 101, 102, 103, 105, 106, 108, 109, 110, 111, 112],
                           [44, 50, 46, 43, 52, 59, 49, 53, 57, 66, 54, 47, 36])
        if hand:
            if bar in (100, 101):
                return round(phrase * (.47 if key == top else .53))
            return round(phrase * (.67 if pos == 0 else .58 if pos % BEAT == 0 else .45))
        return round(phrase * (.69 if key != top else .96 if pos % 96 else 1))
    raise ValueError(f'Unexpected bar {bar}')


def prepare(*, reduction=None):
    WORK.mkdir(exist_ok=True, parents=True)
    run([tool('lilypond'), '-dno-point-and-click', '-o', WORK / 'signal', reduction or SCORE],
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
    closing, inner = a1_return(midi, notes, song, top)
    leads.update(inner)
    for track in midi.tracks:
        tick = 0
        for msg in track:
            tick += msg.time
            if msg.type == 'note_on' and msg.velocity:
                t = tick * BEAT / midi.ticks_per_beat
                msg.velocity = touch(msg.channel, t, msg.note, top[msg.channel, t][0],
                                     msg.velocity, leads, closing)
                if reduction is None and msg.channel == 0 and (t, msg.note) not in leads:
                    bar, pos = position(t)
                    if bar in REPLY_TOUCH and pos in REPLY_TOUCH[bar]:
                        msg.velocity = round(msg.velocity * REPLY_TOUCH[bar][pos])
    pedal_track(midi, solo=reduction is None)
    midi.save(WORK / 'signal-performance.midi')
    return midi


def schedule(midi):
    """Accumulate integer tick × microsecond products, rounding only at the DAC rate."""
    elapsed, tempo = 0, 500000
    for msg in mido.merge_tracks(midi.tracks):
        elapsed += msg.time * tempo
        if msg.type == 'set_tempo':
            tempo = msg.tempo
        elif msg.type == 'control_change' and msg.control in (64, 66) and msg.channel == 0:
            # One piano. Negative keys carry the shared pedal controllers.
            yield round(elapsed * RATE / (midi.ticks_per_beat * 1_000_000)), -msg.control, msg.value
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
                if key < 0:
                    lib.sfizz_send_cc(synth, at - start, -key, velocity)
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
