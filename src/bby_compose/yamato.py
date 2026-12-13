"""Compare the edited Yamato lead with both independent D-minor scores."""

from itertools import groupby

import mido

from .cli import compile_midi, events

# Phrase starts in quarter notes from the beginning of each MIDI, including
# the pickup. Sunset goes straight from the first cadence to the upper call.
# The last row gives the end of the phrase, including its final held note.
#                                    Song   Sunset  Sorrow
PHRASES = [
    ("Opening call",                    40,      3,      3),
    ("Second departure",               48,     11,     11),
    ("Falling answer",                 56,     19,     19),
    ("First cadence",                  61,     24,     24),
    ("First march",                    77,   None,     40),
    ("March answer",                   85,   None,     48),
    ("Upper call",                     96,     39,     59),
    ("Upper departure",               104,     47,     67),
    ("First high reply",              112,     55,     75),
    ("Second high reply",             120,     63,     83),
    ("March reprise",                 133,     76,     92),
    ("Rise to the call",              141,     84,    100),
    ("Final call",                    149,     92,    108),
    ("End",                           165,    104,    120),
]
PARTS = ("song", "sunset", "sorrow")
# Two groups of five Cs in Signal II. Bar and offset in 48 PPQ ticks
# map to pitch and duration. All other melody attacks follow the song.
SECOND_STATEMENT = {
    (72, 36): (60, 6), (72, 48): (60, 12),
    (74, 0): (60, 24), (74, 24): (60, 12),
}

# Onde keeps the 109 entries of the edited lead. Each change applies through
# the last indicated onset, counted from the first pickup G at index zero.
ONDE_OCTAVES = {
    i: shift
    for first, last, shift in [
        (3, 5, -1), (7, 9, 1), (16, 16, 1), (23, 23, 1),   # first two calls
        (37, 38, 1), (50, 52, 1), (60, 62, -1),            # march and answer
        (67, 68, 1), (74, 82, 1), (86, 89, 1), (101, 108, 1),
    ]
    for i in range(first, last + 1)
}


def onde_pitch(index, song_key):
    return song_key + 12 * (1 + ONDE_OCTAVES.get(index, 0))


# IV stretches the last two phrases across A1's long bass rolls. These are
# locations in the piano part. Pitches come from the independent song score.
RETURN_PHRASES = {
    "Rise to the call": [(231, 0), (231, 2), (232, 0), (232, 3),
                         (233, 0), (233, 1), (233, 2), (234, 0)],
    "Final call": [(235, 0), (235, 1), (235, 3), (236, 0),
                   (236, 2), (237, 0), (238, 0), (239, 0)],
}


def return_melody(song):
    """Yield (phrase, piano beat, sounding key) for the two closing lines."""
    for name, start, stop in passages("song"):
        if name in RETURN_PHRASES:
            keys = [k + 24 for beat, k, _ in song if start <= beat < stop]
            for (bar, pos), k in zip(RETURN_PHRASES[name], keys, strict=True):
                yield name, 4 * (bar - 1) + pos, k


# Only the following counterlines share a MIDI channel with the principal
# voice. The violin answer in Sorrow bars 19–23 has its own staff and channel.
REPLIES = {
    "song": set(),
    "sunset": {(26, 74), (62, 74)},
    "sorrow": {(25, 55), (25.5, 53), (26, 52), (27.5, 50)},
}


def theme(midi, part):
    """Return (beat, key, length) in C minor, preserving each reattack."""
    shift = 0 if part == "song" else -2
    channel = 1 if part == "sorrow" else 0
    return sorted((t / 48, key + shift, duration / 48)
                  for ch, t, key, duration, _ in events(midi)
                  if ch == channel and (t / 48, key) not in REPLIES[part])


def passages(part):
    col = 1 + PARTS.index(part)
    for i, row in enumerate(PHRASES[:-1]):
        start = row[col]
        if start is not None:
            end = next(r[col] for r in PHRASES[i+1:] if r[col] is not None)
            yield row[0], start, end


def contour(rows, part):
    """Compare pitch changes across parts. Retain octaves within each register."""
    result = {}
    for title, start, end in passages(part):
        keys = []
        for beat, key, _ in rows:
            if start <= beat < end:
                # Match the register of the singer. Sorrow moves from cello to
                # violin mid-phrase at 1:56 and drops back an octave at the call.
                if part == "sunset":
                    key -= 12
                elif part == "sorrow":
                    if beat < 40 or 59 <= beat < 76 or beat >= 108:
                        key -= 12
                    elif 100 <= beat < 108:
                        key -= 24
                keys.append(key)
        result[title] = [k for k, _ in groupby(keys)]
    return result


def compare(midi):
    """Fail on a missed step, even when all piano statements copy the same error."""
    lines = {name: theme(midi[name], name) for name in PARTS}
    expected = contour(lines["song"], "song")
    for name in PARTS[1:]:
        reference = contour(lines[name], name)
        for title, keys in reference.items():
            lead = expected[title]
            if title == "Final call":
                # The TV singer repeats the preceding G for the first syllable.
                if lead[:1] != [55] or expected["Rise to the call"][-1:] != [55]:
                    raise ValueError("Missing G pickup to the final call")
                lead = lead[1:]
            if name == "sorrow" and title == "Second high reply":
                # Sorrow holds F. Sunset plays the full F–E-flat–F turn.
                if lead[2:5] != [53, 51, 53]:
                    raise ValueError("Missing F–E-flat–F in the second high reply")
                lead = lead[:3] + lead[5:]
            if keys != lead:
                raise ValueError(f"{title}: {name} gives {keys}, song gives {lead}")
        print(f"{name}: {len(reference)} phrases checked in C minor")
    return lines


def check_instrumentals(song, sources, output):
    midis = {"song": song}
    for name in PARTS[1:]:
        path = output / f"{name}.midi"
        compile_midi(sources / f"{name}.ly", path)
        midis[name] = mido.MidiFile(path)
    compare(midis)
