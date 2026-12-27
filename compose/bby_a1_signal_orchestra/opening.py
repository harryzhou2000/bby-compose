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
    # piano's left-hand rhythm before leading into the first verse.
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
                      (42, 0, 48), (44, 0, 44), (44, 48, 46),
                      (45, 0, 41), (45, 96, 43), (46, 0, 43)]:
        s.add('tbn', b, p, key, 12 if b == 46 else 48, 60 if b < 41 else 71)
    _march(s)
    _links(s)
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
    # The horns open the offbeats into longer notes towards 32.
    s.add('h1', 30, 0, 60, 96, 49)
    s.add('h1', 30, 96, 63, 96, 54)
    s.add('h1', 31, 0, 65, 144, 58)
    s.add('h1', 31, 144, 68, 48, 55)
    s.add('h1', 32, 0, 67, 96, 54)
    s.add('va', 32, 96, 62, 96, 50)

    # Bind the two falls of E-flat–C in the seconds with a quiet
    # clarinet, leaving the Neapolitan at 37 to oboe and horn.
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

    # Rising bass answering C–D–E-flat. Bring the horns back together
    # on beat two after the solo trumpet.
    s.add('h2', 44, 0, 56, 48, 57)
    s.add('h2', 44, 48, 58, 48, 59)
    s.add('h2', 44, 96, 60, 96, 63)
    s.add('h2', 45, 0, 65, 96, 66)
    s.add('h2', 45, 96, 62, 96, 70)
    s.add('h1', 47, 48, 60, 48, 74)
    s.add('h1', 47, 96, 65, 96, 65)
    s.add('h1', 48, 0, 64, 96, 54)
    s.add('h2', 48, 0, 52, 96, 65)
    s.add('tbn', 48, 0, 48, 96, 78)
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


def _march(s):
    # The snare anticipates the two Gs. Lean on the offbeats and let each
    # pair of quiet sixteenths run into the next eighth.
    for b in range(18, 50):
        if b == 46:
            continue
        if b == 24:
            for p in range(0, 192, 32):
                s.add('sn', b, p, 48, 32, 66 + p // 12)
            continue
        if b == 41:
            strokes = (144, 156, 168, 180)
        elif b in (25, 47):
            strokes = (0, 96) if b == 25 else (48, 96)
        elif b in (18, 27, 32, 45):
            strokes = (0, *range(24, 192, 12))
        else:
            strokes = (0, 12, 24, 48, 60, 72, 96, 108, 120, 132, 144, 156, 168)
        for p in strokes:
            level = (59, 46, 77, 51)[p // 12 % 4]
            if b in (18, 41):
                level += 12 if p % 48 != 24 else 2
            elif 36 <= b <= 38 or b == 49:
                level -= 12
            span = 24 if p % 48 == 24 and p + 12 not in strokes else 12
            s.add('sn', b, p, 48, span, level)

    # Weight on the first and third beats. Leave room for the wind
    # bridge and cut off before the exposed title call.
    for b in (19, 20, 21, 22, 23, 25, 26, 28, 29, 30, 31, 32, 33, 34,
              35, 36, 39, 40, 42, 43, 44, 45, 47, 48):
        for p in ((48, 96) if b == 47 else (0, 96)):
            s.add('bd', b, p, 36, 24, 80 if not p else 69)
    for b, key in ((24, 43), (32, 39), (40, 43), (48, 36)):
        s.add('tim', b, 0, key, 48, 77)
    # VPO maps the pair of hand cymbals to C-sharp, the roll to C.
    for b in (25, 26, 27, 33, 34, 35, 36, 40, 48):
        s.add('cym', b, 0, 61, 72, 91 if b in (33, 48) else 76)
    s.add('cym', 25, 96, 61, 72, 68)
    for p in (24, 72):
        s.add('cym', 41, p, 61, 24, 78)
    s.add('cym', 47, 48, 61, 36, 78)
    s.add('cym', 47, 96, 61, 48, 81)


def _links(s):
    # The replies sound inside the sustained C and G, before the
    # returning pickups. Let the lower brass turn back into the tune.
    for b, keys in ((20, (60, 58, 57)), (22, (63, 62, 61))):
        for p, key in zip((48, 72, 96), keys):
            # In 20 the piano passes through A-flat. Let it lift first.
            delay = 12 if (b, p) == (20, 96) else 0
            span = 48 if p == 96 else 24
            s.add('tbn', b, p + delay, key, span - delay, 61 if p < 96 else 63)
    s.add('h2', 20, 72, 58, 24, 52)
    s.add('h2', 20, 108, 57, 36, 52)
    # The triplets grow out of the bass and fill both brass registers.
    for p, bass, high in zip(range(0, 192, 32), (43, 41, 42, 43, 44, 45),
                            (71, 72, 73, 74, 75, 76)):
        s.add('tbn', 24, p, bass, 24, 83 + p // 16)
        s.add('h2', 24, p, high - 12, 24, 63 + p // 10)
    # E natural falls to E-flat after the C. The little turning
    # figure is heard twice, the second time against the five strokes.
    for b, third in ((26, 76), (27, 75)):
        s.add('fl', b, 0, third + 12, 156, 55 if b == 26 else 52)
        s.add('ob', b, 0, third, 144, 54 if b == 26 else 48)
        s.add('h2', b, 0, 52 if b == 26 else 51, 120, 68)
        # A chromatic neighbour below G, resolving to G in the next call.
        s.add('v2', b, 36, 67, 12, 80)
        s.add('v2', b, 48, 66, 84 if b == 26 else 108, 77)
        s.add('va', b, 36, 67, 12, 62)
        s.add('va', b, 48, 66, 72, 58)
    s.add('v2', 26, 132, 62, 12, 60)
    s.add('v2', 26, 144, 60, 24, 56)
    s.add('v2', 26, 168, 64, 24, 66)
    # The low woodwind turn begins in the space between the two chords.
    for b in (26, 27):
        s.add('bn', b, 24, 62, 12, 67)
        s.add('bn', b, 36, 67, 12, 70)
        s.add('bn', b, 48, 66, 84, 74)
    # Anticipate the repeated Cs quietly in the resting desks.
    for b in (27, 41):
        for p, key in ((144, 60), (168, 59)):
            s.add('va', b, p, key, 12, 53 if b == 27 else 46, 'short')
    # A dotted reply against the held G, B-flat rising to B natural
    # before the violins re-enter an octave higher.
    for p, key, span in ((48, 70, 36), (84, 70, 12), (96, 71, 36), (132, 71, 12)):
        s.add('h2', 32, p, key - 12, span, 66 + p // 12)
        s.add('ob', 32, p, key, span, 50 + p // 12)

    # A high woodwind answer glances off the upper A-flat and C.
    for p, key in ((96, 89), (108, 87), (120, 92), (144, 96)):
        s.add('fl', 37, p, key, 12 if p < 120 else 24, 61 + (p - 96) // 5)
    for p, key in ((96, 72), (108, 75), (120, 77), (132, 79)):
        s.add('cl', 38, p, key, 12, 59 + (p - 96) // 4)
    # Four C–D flicks across the dominant, then two higher replies.
    # Release the held D early to let the short brass chords through.
    for p in (0, 48, 96, 144):
        s.add('fl', 40, p + 12, 84, 12, 73)
        s.add('fl', 40, p + 24, 86, 12, 78)
        s.add('tpt', 40, p, 74, 24, 78 + p // 12, 'short')
        s.add('va', 40, p, 60, 24, 83, 'short')
        s.add('va', 40, p + 24, 62, 12, 56, 'short')
        s.add('tbn', 40, p, 43, 24, 88, 'short')
        s.add('bn', 40, p, 55, 24, 85, 'short')
    for p, key in enumerate((86, 87, 90, 91, 86, 87, 90, 91)):
        s.add('fl', 41, p * 12, key, 12, 63 + 2 * p)
        if p in (2, 6):
            s.add('tpt', 41, p * 12, 79, 24, 90, 'short')
            s.add('tbn', 41, p * 12, 55, 24, 89, 'short')
    # Climb into the last G. At the break all the desks drop out
    # except for the trumpet and the traces of the piano's octaves.
    for i, key in enumerate((71, 72, 74, 75, 77, 78, 79, 80)):
        s.add('fl', 45, 96 + i * 12, key + 12, 12, 55 + i * 4)
    # Re-enter on the second beat after the exposed E-flat.
    for p, key in ((48, 44), (96, 46)):
        s.add('tbn', 47, p, key, 36, 83)
        s.add('h2', 47, p, key + 12, 36, 73)
    s.add('fl', 47, 48, 84, 36, 64)
    s.add('fl', 47, 96, 89, 36, 67)
    for p, key in ((144, 67), (156, 68), (168, 70), (180, 71)):
        s.add('cl', 47, p, key, 12, 62 + (p - 144) // 3)


def _song(s, n):
    b, p, level = n.bar, n.pos, n.velocity
    if b <= 23:
        # The lower octave is the singing voice here.
        s.play(n, 'v1', level - 8)
        s.play(n, 'va', level + (3 if b in (22, 23) else 9), shift=-12)
        s.play(n, 'h1', level - 7, shift=-12)
    elif b <= 26:
        span = 144 if b == 26 else None
        s.play(n, 'v1', level - 12, length=span)
        s.play(n, 'h1', level - 7, shift=-12, length=span)
        s.play(n, 'tpt', level + 5, length={24: 156, 25: 72, 26: 36}[b])
    elif b < 32 or (b == 32 and p == 0):
        s.play(n, 'v1', level + 8)
        s.play(n, 'va', level + (12 if b < 31 else 4), shift=-12)
        if b >= 31:
            s.play(n, 'tpt', level + 1, shift=-12)
    elif b < 36 or (b == 36 and p < 144):
        s.play(n, 'v1', level + 9)
        s.play(n, 'tpt', level + 1, shift=-12)
    elif b <= 41:
        s.play(n, 'v1', level - (14 if b <= 38 else 7), length=84 if b == 40 else None)
        s.play(n, 'h2', level + 1, shift=-12, length=84 if b == 40 else None)
        if b <= 39:
            s.play(n, 'ob', level - (10 if b == 39 else 1), shift=-12)
    elif b <= 45:
        s.play(n, 'v1', level - 1)
        s.play(n, 'va', level + (8 if b < 44 else 1), shift=-12)
        s.play(n, 'h1', level - 6, shift=-12)
    elif b == 46 or (b == 47 and p < 96):
        span = {0: 12, 24: 36, 72: 18, 96: 30, 144: 30}[p] if b == 46 else 48
        s.play(n, 'solo', 87 if b == 46 else 86, shift=-12, length=span)
        s.play(n, 'v1', 72 if p == 0 and b == 46 else 32, length=12 if b == 46 else 24)
    else:
        s.play(n, 'v1', level + 2)
        s.play(n, 'tpt', level + 4, shift=-12, length=144 if b == 48 else None)


def _responses(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b < 24:
        s.play(n, 'v2' if k == 63 else 'cl', 50 if b == 20 else 43)
    elif b == 24:
        s.play(n, 'v2' if n.top or p == 0 else 'va', 58 + p // 10)
    elif b < 28:
        s.play(n, 'cl', 58 if b == 25 else 38, length=96 if b == 26 and p == 0 else None)
    elif b <= 32:
        s.play(n, 'va' if k == 70 and b == 32 else 'v2', 49 + b - 28)
    elif b <= 41:
        s.play(n, 'va' if b == 34 and k == 72 else 'v2',
               71 if b in (33, 40, 41) else 61)
    elif b <= 45:
        s.play(n, 'v2', 59)
    elif b <= 47:
        s.play(n, 'v2', 35 if b == 46 else 62, length=12 if b == 46 else None)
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
    elif (b == 20 and p == 96) or (b == 22 and p == 144):
        # Keep the piano's neighbouring tones brief under the brass reply.
        s.play(n, 'hp', 41, length=12)
    elif b == 47 and not p:
        s.play(n, 'cb', 43, length=48)
    elif b == 41 and p >= 96:
        s.play(n, 'hp', 34, length=12)
    elif b == 46:
        s.play(n, 'vc' if n.top else 'cb', 75 if not p else 35, style='short', length=12)
    elif b < 24 or b in (25, 26, 32):
        if p == 0 or (p == 96 and k < 48):
            s.play(n, 'cb', 76 if p == 0 else 70, length=96)
        elif not n.top:
            s.play(n, 'hp', 52)
        else:
            s.play(n, 'vc', 67 if p % 48 == 0 else 54)
    else:
        if b != 49 and (p == 0 or (p in (48, 96, 144) and k < 48 and b not in (40, 41))):
            s.play(n, 'cb', 69 if b < 45 else 72, length=48 if b == 44 or p == 144 else 96)
        elif b in (33, 34, 35, 39, 40, 41, 44, 45, 47) and n.top:
            s.play(n, 'vc', 68 if p % 48 == 0 else 62)
        else:
            s.play(n, 'hp', 47 if 36 <= b <= 38 else 60 if b != 49 else 54 - p // 24)
