"""Scintillante, the call and the first answer, bars 1–49."""


def arrange(s):
    for n in s.notes:
        if n.bar <= 8:
            _scintillante(s, n)
        elif n.bar <= 17 or (n.bar == 18 and n.pos < 144):
            _call(s, n)
        elif n.lead:
            _song(s, n)
        elif n.hand:
            _undercurrent(s, n)
        else:
            _responses(s, n)

    # Let notes of the solo figure persist in the bows. Hold E-flat
    # through the A-flat, then let it fall to D over the bass B-flat.
    s.add('v2', 2, 0, 63, 192, 44)
    s.add('v1', 2, 48, 72, 144, 46)
    s.add('v2', 3, 0, 62, 192, 45)
    s.add('v1', 3, 0, 70, 96, 47)
    s.add('v1', 3, 96, 71, 96, 55)
    s.add('v1', 4, 0, 72, 72, 60)
    # The same ascent comes out of the arpeggios in the second phrase.
    for b, p, key, level in [(5, 0, 67, 49), (5, 96, 68, 51),
                             (6, 0, 70, 55), (6, 96, 72, 62)]:
        s.add('v2', b, p, key, 96, level)
    s.add('v1', 6, 0, 77, 96, 56)
    s.add('v1', 6, 96, 79, 96, 58)
    s.add('v1', 7, 0, 80, 96, 65)
    s.add('v2', 7, 0, 72, 96, 62)

    # A B-flat pedal under the opening calls. The snare borrows the
    # piano's left-hand rhythm and rests when the melody enters.
    s.add('cb', 9, 0, 34, 168, 72)
    s.add('cb', 10, 0, 34, 144, 65)
    s.add('cb', 11, 0, 34, 144, 65)
    s.add('cb', 12, 0, 34, 120, 72)
    for b in (9, 11):
        s.add('tbn', b, 0, 46, 48, 78)
    for b in (10, 11):
        s.add('sn', b, 144, 48, 24, 64)
        s.add('sn', b, 168, 48, 24, 57)
    for p in (48, 72, 96, 120):
        s.add('sn', 12, p, 48, 24, 48 + p // 6)
    for b in (15, 16):
        for p in (0, 48, 96, 132, 168):
            s.add('tbn', b, p, 43, 24, 84 if not p else 75)
        for p in (0, 96):
            s.add('tim', b, p, 43, 48, 83 if not p else 74)
        for p in (0, 12, 24, 48, 60, 72, 96, 108, 120, 132, 156, 168):
            s.add('sn', b, p, 48, 12, 76 if p % 48 == 0 else 55 if p % 48 == 12 else 63)
    s.add('tim', 17, 0, 36, 72, 88)
    s.add('cym', 17, 0, 60, 96, 76)
    s.add('h1', 17, 0, 67, 192, 72)

    # Answer the pickup in contrary motion beneath the G of bar 22.
    # The trombone takes the stronger beats from the moving string bass.
    for b, p, key in [(19, 0, 48), (19, 144, 46), (21, 0, 48), (23, 0, 44),
                      (28, 0, 48), (30, 0, 48), (33, 0, 48), (35, 0, 48),
                      (41, 0, 43), (42, 0, 48), (44, 0, 44), (44, 48, 46),
                      (45, 0, 41), (45, 96, 43), (46, 0, 43), (46, 144, 46)]:
        s.add('tbn', b, p, key, 48, 60 if b < 41 else 71)
    for p in (0, 12, 24, 48, 72):
        s.add('sn', 27, p, 48, 12 if p < 24 else 24, 68 if not p else 56)
    for p in (96, 144, 168):
        s.add('sn', 41, p, 48, 24, 52 + (p - 96) // 5)
    for b in (24, 46):
        s.add('tim', b, 0, 43, 48, 76)
    s.add('cym', 46, 0, 60, 96, 72)
    s.add('v2', 21, 0, 63, 96, 45)
    s.add('v2', 21, 96, 62, 48, 46)
    s.add('v2', 21, 144, 63, 48, 48)
    s.add('v2', 22, 0, 67, 96, 53)
    s.add('v2', 22, 96, 65, 48, 48)
    s.add('v2', 22, 144, 63, 48, 46)
    s.add('v2', 23, 0, 60, 96, 46)
    s.add('v2', 23, 96, 63, 96, 49)
    s.add('bn', 22, 0, 51, 144, 57)
    s.add('bn', 22, 144, 48, 48, 54)
    s.add('bn', 23, 0, 44, 96, 57)
    s.add('bn', 23, 96, 41, 96, 59)
    # The horns support the first repeated Cs. Opening the
    # offbeats into long notes towards 32 gives the second phrase lift.
    s.add('h1', 30, 0, 60, 96, 49)
    s.add('h1', 30, 96, 63, 96, 54)
    s.add('h1', 31, 0, 65, 144, 58)
    s.add('h1', 31, 144, 68, 48, 55)
    s.add('h1', 32, 0, 67, 96, 54)
    s.add('va', 32, 96, 62, 96, 50)

    # Bind the two falls of E-flat–C in the seconds with a quiet
    # clarinet, leaving the Neapolitan at 37 to the violins.
    s.add('cl', 33, 0, 67, 96, 57)
    s.add('cl', 33, 96, 63, 48, 52)
    s.add('cl', 33, 144, 62, 48, 54)
    s.add('cl', 34, 0, 63, 96, 54)
    s.add('cl', 34, 96, 67, 96, 59)
    s.add('cl', 35, 0, 68, 144, 62)
    s.add('cl', 35, 144, 65, 48, 56)
    s.add('cl', 36, 0, 63, 96, 52)
    s.add('va', 37, 0, 61, 96, 44)
    s.add('va', 37, 96, 60, 96, 46)
    s.add('va', 38, 0, 63, 144, 50)
    s.add('va', 38, 144, 65, 48, 54)
    # Carry the suspension from the end of bar 39 into the dominant.
    s.add('h1', 39, 0, 60, 144, 54)
    s.add('h1', 39, 144, 63, 96, 57)
    s.add('h1', 40, 48, 62, 48, 60)
    s.add('h1', 40, 96, 59, 96, 59)
    s.add('h1', 41, 0, 55, 96, 54)

    # Rising bass answering the ascent C–D–E-flat. At the title let
    # the octaves stand clear for a beat before harmonising the B-flat.
    s.add('h2', 44, 0, 56, 48, 57)
    s.add('h2', 44, 48, 58, 48, 59)
    s.add('h2', 44, 96, 60, 96, 63)
    s.add('h2', 45, 0, 65, 96, 66)
    s.add('h2', 45, 96, 62, 96, 70)
    s.add('h1', 46, 144, 65, 36, 64)
    s.add('h1', 47, 0, 60, 96, 69)
    s.add('h1', 47, 96, 65, 96, 65)
    s.add('h1', 48, 0, 64, 96, 54)
    s.add('vc', 49, 0, 48, 96, 55)


def _scintillante(s, n):
    b, p, k = n.bar, n.pos, n.key
    if n.hand:
        if b == 4 and p >= 96:
            s.play(n, 'vc', 68 if p == 96 else 60, style='short',
                   length=12 if p < 120 else 24)
        elif b == 4 or (b == 7 and p < 96):
            s.play(n, 'vc', 52 + p // 6)
        elif b in (2, 3, 5, 6):
            viola = k >= 48 and n.top
            s.play(n, 'va' if viola else 'vc', 39 + 2 * b,
                   length=48 if b == 6 and viola else 96)
        else:
            s.play(n, 'bn' if n.top else 'cb', 67 if b == 7 else 47)
    elif b in (1, 2, 3, 5, 6) or (b == 7 and p < 96):
        # One bow per group. The harp joins only the second wave,
        # an octave or two below the crests of the violin.
        s.play(n, 'sv', n.velocity + 15 + (4 if b == 3 else 0))
        if b in (5, 6) and p % 48 == 0:
            s.play(n, 'hp', 44 + p // 24, shift=-12)
    elif b == 7:
        s.play(n, 'v1' if n.top else 'v2' if k > 62 else 'va',
               69 if p == 96 else 57)
    elif n.top:
        s.play(n, 'sv', 72 if b == 4 else 52 - p // 7)
    else:
        s.play(n, 'v2' if k == 67 else 'va', 59 if b == 4 else 43)


def _call(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b <= 14:
        half = 96 if b == 10 and p == 48 else None
        if n.lead:
            # One register for the trumpet throughout. Violin I catches
            # its upper octave and takes flight in the rising arpeggio.
            level = 76 + (n.velocity - 78) // 2
            s.play(n, 'tpt', level, shift=-12, length=half)
            s.play(n, 'v1', level - 16, length=half)
        elif n.hand:
            if b == 12 and 48 <= p < 144:
                s.play(n, 'vc', 65)
            elif (k <= 48 and not n.top) or k in (43, 46):
                s.play(n, 'vc', 69 if p % 96 == 0 else 61)
                if b >= 13 and p % 96 == 0:
                    s.play(n, 'cb', 62, shift=-12, length=48)
            elif k >= 58:
                s.play(n, 'va' if n.top else 'bn', 61, style='short')
            else:
                middle = (b, p, k) in ((10, 144, 53), (11, 48, 55), (11, 168, 53))
                s.play(n, 'bn' if n.top or middle else 'tbn', 62)
        elif (k <= 63 or (k in (65, 67) and b in (10, 14))
              or (k == 70 and (b, p) in ((10, 48), (12, 0), (13, 96)))
              or (b, p, k) == (14, 0, 68)):
            s.play(n, 'h2', 65, length=half)
        elif k <= 74:
            s.play(n, 'h1', 70, length=half)
        else:
            s.play(n, 'v2', 66)
    elif b <= 16:
        if n.lead:
            # Take the attack from the louder of the piano's two
            # octaves, even when the last call loses its doubling.
            attack = max(q.velocity for q in s.notes
                         if not q.hand and q.bar == b and q.pos == p)
            s.play(n, 'tpt', min(103, attack + 5), shift=-12)
            s.play(n, 'v1', attack - 34)
        elif not n.hand:
            if b == 15 and p >= 132:
                s.play(n, 'hp', 46)
            elif b == 16 and p in (36, 42, 84, 90):
                s.play(n, 'fl', 60)
            else:
                s.play(n, 'v2', 66)
        else:
            part = {31: 'cb', 43: 'cb', 48: 'vc', 50: 'vc', 53: 'va',
                    55: 'va', 59: 'bn', 60: 'bn', 62: 'cl'}[k]
            if b == 15 and p in (0, 96) and k == 43:
                part = 'vc'
            s.play(n, part, 77 if k <= 43 else 66, style='short',
                   length=12 if n.length < 12 else None)
    elif n.lead:
        s.play(n, 'tpt', 78, shift=-12, length=240)
        s.play(n, 'v1', 57, length=240)
    elif n.hand:
        part = 'cb' if k <= 43 else 'vc' if k <= 51 else 'va' if k == 55 else 'bn'
        if (b, p, k) == (17, 0, 43) or (b, p, k) == (18, 24, 48):
            part = 'tbn'
        s.play(n, part, 44 + n.velocity // 2 - (9 if b == 18 else 0),
               style='short', length=24 if b == 18 else None)
    elif b == 17 or p == 0:
        s.play(n, 'v2', 79 - (p // 8 if b == 17 else 18))
    else:
        s.play(n, 'v2' if n.top else 'va' if k >= 65 else 'cl', 48, style='short')


def _song(s, n):
    b, p, level = n.bar, n.pos, n.velocity
    # The same bow carries the song across the changes in brass colour.
    # Give the two low pickup Gs to the horns with the first violins.
    if b <= 27:
        s.play(n, 'v1', level + (6 if b <= 23 else -4))
        s.play(n, 'h1', level + (4 if b <= 23 else -10), shift=-12)
    elif b < 32 or (b == 32 and p == 0):
        s.play(n, 'v1', level + 8)
        s.play(n, 'tpt', level + 7, shift=-12)
    elif b <= 41:
        s.play(n, 'v1', level + (1 if b == 40 else 7))
        s.play(n, 'h2', level + 5, shift=-12)
    elif b <= 43:
        s.play(n, 'tpt', level + 3)
        s.play(n, 'va', level + 6, shift=-12)
    else:
        # Open the distance between brass and strings at the title.
        # Leave the final high C suspended above the interlude.
        s.play(n, 'v1', level + (4 if b < 46 else -2 if b < 48 else -13))
        if b < 48:
            s.play(n, 'tpt', level + (5 if b >= 46 else -6), shift=-12 if b >= 46 else 0)


def _responses(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b < 24:
        s.play(n, 'va' if k == 63 else 'cl', 57 if b == 20 else 50)
    elif b == 24:
        s.play(n, 'v2' if n.top or p == 0 else 'va', 58 + p // 10)
    elif b < 28:
        s.play(n, 'cl', 58 if b == 25 else 53, length=96 if b == 26 and p == 0 else None)
    elif b <= 32:
        s.play(n, 'va' if k == 70 and b == 32 else 'v2', 49 + b - 28)
    elif b <= 41:
        s.play(n, 'va' if b == 34 and k == 72 else 'v2',
               71 if b in (33, 40, 41) else 61)
    elif b <= 45:
        s.play(n, 'v2', 59)
    elif b <= 47:
        s.play(n, 'v2', 73)
    elif b == 48 and k == 76:
        s.play(n, 'fl', 53)
        s.play(n, 'va', 56, shift=-12)
    else:
        s.play(n, 'v2', 61 if b == 48 else 67 - p // 12,
               length=120 if b == 48 and p else 96 if b == 49 and p == 96 else None)


def _undercurrent(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b in (28, 29, 30, 31, 42, 43):
        # Bowed downbeats against the offbeat chords.
        if p % 48 == 0:
            s.play(n, 'cb' if k <= 46 else 'vc', 79 if p == 0 else 71, style='short')
        elif b < 32 and k <= 55 and not n.top:
            s.play(n, 'vc', 56, style='short')
        else:
            s.play(n, 'hp', 50 if b < 32 else 54)
    elif b == 24:
        s.play(n, 'vc' if n.top else 'cb', 57 + p // 10)
    elif b == 27:
        if p < 96:
            s.play(n, 'vc', 72 if p == 0 else 62, style='short', length=12 if p < 24 else 24)
        else:
            s.play(n, 'hp', 51)
    elif b == 46:
        s.play(n, 'vc' if n.top else 'cb', 73)
    elif b < 24 or b in (25, 26, 32):
        if p == 0 or (p == 96 and k < 48):
            s.play(n, 'cb', 67 if p == 0 else 60, length=96)
        elif not n.top:
            s.play(n, 'hp', 52)
        else:
            s.play(n, 'vc', 61 + (5 if p % 48 == 0 else 0))
    else:
        if b != 49 and (p == 0 or (p in (48, 96, 144) and k < 48 and b not in (40, 41))):
            s.play(n, 'cb', 69 if b < 45 else 72, length=48 if b == 44 or p == 144 else 96)
        elif b in (33, 34, 35, 39, 40, 41, 44, 45, 47) and n.top:
            s.play(n, 'vc', 68 if p % 48 == 0 else 62)
        else:
            s.play(n, 'hp', 60 if b != 49 else 54 - p // 24)
