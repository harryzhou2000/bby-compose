"""Sviluppo, bars 144–191. Dovetail the sixth, the five strokes and the song."""


def _five(s, n, part, level, shift=0):
    # Two sixteenths, three eighths. The piano MIDI halves these durations
    # for staccato. The short orchestral patches make their own releases.
    s.play(n, part, level, shift=shift, style='short', length=12 if n.pos < 24 else 24)


def _strings(n):
    """Divide the three-note chords at the summit and in the stringendo."""
    if n.top:
        return 'v1'
    middle = {
        168: {0: 80, 72: 84, 144: 77},
        169: {0: 73, 72: 77, 144: 73},
        172: {0: 68, 96: 77},
        173: {0: 72, 72: 74, 144: 77},
        174: {0: 74, 12: 74, 24: 74, 48: 77, 72: 83, 96: 84, 144: 83},
        175: {0: 80},
        190: {48: 72, 72: 75, 96: 77, 144: 80},
        191: {0: 83},
    }
    return 'v2' if n.key == middle[n.bar][n.pos] else 'va'


def _sixth(s, n):
    b, p = n.bar, n.pos
    if n.hand:
        if b in (148, 149) and p < 96:
            # Five strokes in bassoon and cello. The cellos keep the last
            # note to sing F–G–F while the first violins descend.
            level = (68 if not p else 59) + p // 10 + 4 * (b - 148)
            _five(s, n, 'bn', level)
            _five(s, n, 'vc', level - 5)
        else:
            level = (52, 63, 52, 54, 58, 65, 61, 61)[b - 144]
            if b == 144 and p >= 96:
                level = 62  # D–E-flat–C–G
            s.play(n, 'vc', level - (p // 16 if b == 151 else 0))
    elif b == 150:
        part = 'ob' if n.top else 'cl'
        level = (67 if n.top else 54) + p // 16
        if p < 96:
            _five(s, n, part, level)
        else:
            s.play(n, part, level)
    elif n.top:
        part = ('ob', 'ob', 'cl', 'cl', 'v1', 'v1', None, 'v1')[b - 144]
        level = (61, 52, 62, 61, 65, 68, 0, 77)[b - 144]
        s.play(n, part, level + (4 if p == 24 else 0) - p // (7 if b == 151 else 24))
    else:
        s.play(n, 'va', 54 if b == 151 else 44)


def _cantabile(s, n):
    b, p = n.bar, n.pos
    swell = (58, 61, 64, 67, 72, 67, 62, 58)[b - 152]
    if n.hand:
        s.play(n, 'hp', swell - (7 if p % 48 == 0 else 16), length=16)
        # Float fragments of the title call up through the triplets.
        if (b == 155 and 80 <= p <= 144) or (b == 157 and 96 <= p <= 144):
            s.play(n, 'va', 75 if p in (96, 128) else 70, length=16)
    elif n.top:
        s.play(n, 'v1', swell + (4 if p == 72 else 0), length=96 if n.length == 84 else None)
        if (b == 155 and p >= 120) or b in (156, 157):
            s.play(n, 'fl', swell - 13)
    else:
        s.play(n, 'v2' if b >= 156 else 'cl', swell - 15, length=96 if n.length == 84 else None)


def _exchange(s, n):
    b, p = n.bar, n.pos
    low = n.hand
    if b < 164:
        # The five strokes change ends every bar, against running answers.
        strokes = bool(low) == (b % 2 == 0)
        level = 64 + 3 * (b - 160)
        if strokes and p < 96:
            part = 'bn' if low else 'ob' if n.top else 'cl'
            _five(s, n, part, level + (6 if n.top else -7))
            if low:
                _five(s, n, 'vc', level + 3)
        else:
            s.play(n, 'vc' if low else 'v1' if n.top else 'v2', level - (5 if n.top else 16))
            if b == 162 and 48 <= p < 96:
                s.play(n, 'fl', 68)
            if b == 163 and not low and p >= 144:
                s.play(n, 'cl', 70)  # Answer the D–E-flat–C–G with F–G–F.
    elif low:
        if b == 164 and p < 96:
            _five(s, n, 'bn', 76)
            _five(s, n, 'vc', 78)
        else:
            s.play(n, 'vc' if n.top else 'cb', 75 if p % 48 == 0 else 65)
    elif n.top:
        s.play(n, 'v1', 73 + 3 * (b - 164) + (6 if p % 48 == 0 else 0))
        if (b == 166 and p not in (0, 96)) or (b == 167 and p < 96):
            s.play(n, 'fl', 66)
    else:
        s.play(n, 'va' if n.key <= 68 else 'v2', 69)


def _summit(s, n):
    b, p, k = n.bar, n.pos, n.key
    if n.hand:
        if b == 174:
            s.play(n, 'vc' if n.top else 'cb', 88, style='short' if p < 96 else 'arco')
        elif b == 175:
            s.play(n, 'vc' if n.top else 'cb', 100 - p // 3)
        elif k < 36 or not n.top:
            s.play(n, 'cb', 86, length=96 if b in (168, 169, 173) else 48)
        else:
            s.play(n, 'vc', 81 if p in (0, 72, 144) else 70)
        return

    if b == 171:
        # Hold the 3+3+2 line above the four-quarter C–D–E-flat–C.
        if (p, k) in ((0, 84), (72, 80), (144, 75)):
            s.play(n, 'v1', 80 - p // 24)
        else:
            s.play(n, 'v2', 90)
            s.play(n, 'h1', 88, shift=-12)
            s.play(n, 'ob', 76)
    elif b == 175 and p:
        s.play(n, 'v1' if p < 96 else 'cl', 96 - p // 4)
    elif b in (170, 172) and n.top:
        s.play(n, 'v1', 84 if p % 48 == 0 else 74)
        if (b == 170 and p >= 96) or (b == 172 and p < 96):
            s.play(n, 'fl', 69)
    else:
        # Top / middle / foot of each three-note chord. Keep the horns
        # well below the violins. Delay the trumpet until the five strokes.
        swell = {168: 92, 169: 87, 172: 80, 173: 87, 174: 90, 175: 103}[b]
        if b == 174:
            swell += p // 12
        if b == 174 and p < 96:
            _five(s, n, _strings(n), swell if n.top else swell - 10)
            if n.top:
                _five(s, n, 'tpt', swell - 5, shift=-12)
            return
        part = _strings(n)
        s.play(n, part, swell if n.top else swell - 10,
               style='short' if b == 172 else 'arco', length=24 if b == 172 else None)
        if b == 168 and part == 'v2':
            # Follow the inner arc so the horn peaks at concert C5.
            s.play(n, 'h1', swell - 5, shift=-12)
        elif n.top and b not in (168, 172):
            s.play(n, 'h1' if b < 174 else 'tpt', swell - 5, shift=-12)


def _lontano(s, n):
    b, p = n.bar, n.pos
    if b < 179:
        if n.hand:
            # A low singing line in the bassoon inverts the earlier balance.
            s.play(n, 'bn' if n.top else 'vc', (54 if n.top else 42) + 3 * (b - 176))
        elif b == 178 and n.key == 68:
            s.play(n, 'va', 40)
        else:
            s.play(n, 'fl' if n.top else 'v2', 44 if n.top else 39)
    elif b < 182:
        if n.hand:
            s.play(n, 'vc', 61 if b == 179 and p >= 96 else 48 + 4 * (b - 179))
        elif n.top:
            s.play(n, 'ob' if b == 179 else 'cl', 56 + 4 * (b - 179))
        else:
            s.play(n, 'va', 47)
    elif b == 182:
        if n.hand:
            s.play(n, 'vc' if n.top else 'cb', 63 - p // 9, length=96 if not p else 48)
        else:
            # Whirl out of C–D–E-flat–C. The harp catches the flute at
            # the summit and carries both sextuplets back to the low G.
            if p < 144:
                s.play(n, 'fl', 70 - p // 8)
            if p >= 96:
                # Ease in under the flute. The top octave rings especially
                # brightly here and can obscure the rest of the cascade.
                s.play(n, 'hp', 42 if p < 120 else 54 - (p - 120) // 5)
    elif n.hand:
        s.play(n, 'vc' if n.top else 'cb', 48)
    else:
        s.play(n, 'cl' if n.top else 'va', 53 - p // 18)


def _stringendo(s, n):
    b, p, k = n.bar, n.pos, n.key
    if n.hand:
        if b == 191:
            s.play(n, 'vc' if n.top else 'cb', 95 if not p else 48, length=96 if not p else 48)
        elif k == 31:
            s.play(n, 'cb', 54 + 5 * (b - 184), length=96 if b < 189 else 12,
                   style='arco' if b < 189 else 'short')
        else:
            detached = b >= 189 or (b == 188 and k != 43)
            s.play(n, 'vc', 52 + 5 * (b - 184), style='short' if detached else 'arco')
    elif b < 188:
        # The strings learn the sixth from the two reeds, a bar apart,
        # then half a bar. The next entry is just a beat long.
        second = b == 185 or (b >= 186 and p >= 96)
        level = 57 + 5 * (b - 184) + (5 if p in (24, 120) else 0)
        s.play(n, 'ob' if second else 'cl', level)
        if b >= 186:
            s.play(n, 'v1' if second else 'v2', level - 5)
    elif b < 190:
        s.play(n, 'v1' if b == 188 else 'v2', 83 if p % 48 == 0 else 73)
        if b == 188 and p < 96:
            s.play(n, 'fl', 65)
        if b == 189 and p >= 96:
            s.play(n, 'cl', 74)
    elif b == 191 and p >= 96:
        s.play(n, {59: 'bn', 62: 'cl', 65: 'ob'}[k], 48)
    elif b == 191 and p:
        s.play(n, 'v1', 100 - p // 2)
        s.play(n, 'fl', 87 - p // 3)
    else:
        level = 100 if b == 191 else 83 + p // 10
        if b == 190 and p < 96:
            _five(s, n, _strings(n), level if n.top else level - 10)
            if n.top:
                _five(s, n, 'h1', level - 9, shift=-12)
        else:
            s.play(n, _strings(n), level if n.top else level - 10)
            if n.top:
                s.play(n, 'h1', level - 9, shift=-12)


def arrange(s):
    voices = (_sixth, _cantabile, _exchange, _summit, _lontano, _stringendo)
    for n in s.notes:
        voices[(n.bar - 144) // 8](s, n)

    # Held tones connect the phrases across the rests in the faster lines.
    for part, b, p, key, length, level in (
        ('va', 144, 0, 55, 144, 43),
        ('cb', 144, 0, 36, 192, 41),
        ('cb', 145, 0, 36, 144, 42),
        ('cb', 146, 0, 37, 144, 43),
        ('va', 146, 48, 56, 96, 43),
        ('cb', 147, 0, 34, 144, 44),
        ('cb', 148, 0, 39, 192, 48),
        ('va', 148, 72, 58, 120, 47),
        ('cb', 149, 0, 41, 192, 50),
        ('va', 149, 72, 60, 120, 49),
        ('cb', 150, 0, 34, 192, 56),
        ('cb', 151, 0, 39, 144, 55),
        ('h1', 151, 0, 55, 144, 54),
        ('h1', 154, 0, 60, 144, 49),
        ('h1', 155, 0, 58, 96, 38),
        ('h1', 156, 0, 56, 96, 47),
        ('h1', 156, 96, 61, 96, 56),
        ('h1', 157, 0, 60, 144, 50),
        ('h1', 158, 0, 58, 144, 37),
        ('h1', 159, 0, 55, 96, 38),
        ('h1', 159, 96, 56, 48, 41),
        ('h1', 159, 144, 55, 48, 39),
    ):
        s.add(part, b, p, key, length, level)
    # The triplets outline a descending stepwise bass. Keep this audible.
    for b, key in enumerate((44, 43, 41, 39, 37, 36, 34, 39), 152):
        s.add('vc' if b != 158 else 'cb', b, 0, key, 144, 54 if b < 155 else 60)

    for b, key in enumerate((41, 34, 39, 32, 37), 160):
        s.add('cb', b, 0, key, 48, 61 + (b - 160) * 3, 'pizz')
    for part, b, p, key, length, level in (
        ('h1', 160, 96, 60, 96, 53),
        ('h1', 161, 96, 58, 96, 55),
        ('h1', 162, 96, 58, 96, 57),
        ('h1', 163, 96, 56, 96, 59),
        ('h1', 164, 0, 56, 192, 62),
        ('h2', 164, 96, 49, 96, 62),
        ('h1', 165, 0, 56, 96, 67),
        ('h1', 165, 96, 59, 96, 72),
        ('h2', 165, 0, 53, 192, 65),
        ('h1', 166, 0, 60, 96, 77),
        ('h1', 166, 96, 64, 96, 78),
        ('h2', 166, 0, 55, 144, 72),
        ('h1', 167, 0, 65, 48, 80),
        ('h1', 167, 96, 65, 48, 81),
        ('h1', 167, 144, 64, 48, 82),
        ('h2', 167, 0, 56, 144, 76),
        ('h2', 167, 144, 55, 48, 79),
        ('cb', 167, 0, 32, 96, 72),
        ('cb', 167, 96, 41, 48, 73),
        ('cb', 167, 144, 36, 48, 80),
        ('tim', 167, 144, 48, 48, 70),
        ('h2', 168, 0, 60, 144, 78),
        ('h2', 168, 144, 56, 48, 73),
        ('h2', 169, 0, 58, 144, 73),
        ('h2', 169, 144, 56, 48, 68),
        ('h1', 170, 0, 55, 24, 71),
        ('h1', 170, 24, 63, 72, 78),
        ('h1', 170, 96, 58, 48, 74),
        ('h1', 170, 144, 55, 48, 69),
        ('cb', 171, 48, 34, 48, 71),
        ('cb', 171, 96, 36, 48, 74),
        ('cb', 171, 144, 32, 48, 70),
        ('cb', 172, 0, 37, 144, 73),
        ('h2', 172, 0, 56, 96, 69),
        ('h2', 172, 96, 61, 96, 73),
        ('h2', 173, 0, 60, 72, 72),
        ('h2', 173, 72, 62, 72, 76),
        ('h2', 173, 144, 65, 48, 81),
        ('cb', 173, 0, 38, 96, 78),
        ('tim', 174, 0, 43, 96, 79),
        ('h1', 174, 96, 72, 48, 86),
        ('h1', 174, 144, 71, 48, 89),
        ('h1', 175, 0, 68, 96, 92),
        ('h2', 174, 96, 55, 48, 80),
        ('h2', 174, 144, 53, 48, 84),
        ('h2', 175, 0, 51, 96, 87),
        ('tbn', 174, 96, 48, 48, 80),
        ('tbn', 174, 144, 50, 48, 83),
        ('tbn', 175, 0, 44, 48, 92),
        ('cym', 175, 0, 60, 48, 67),
        ('cb', 179, 0, 39, 144, 45),
        ('cb', 180, 0, 41, 144, 47),
        ('cb', 181, 0, 38, 96, 50),
        ('cb', 181, 96, 43, 96, 53),
        ('va', 182, 0, 55, 144, 46),
        ('va', 184, 48, 55, 144, 44),
        ('va', 185, 0, 55, 192, 47),
        ('va', 186, 0, 60, 96, 51),
        ('va', 186, 96, 62, 96, 55),
        ('va', 187, 0, 65, 96, 59),
        ('va', 187, 96, 63, 96, 61),
        ('h2', 188, 0, 59, 96, 62),
        ('h2', 188, 96, 62, 96, 66),
        ('h2', 189, 0, 60, 96, 71),
        ('h2', 189, 96, 59, 96, 75),
        ('h2', 190, 0, 60, 96, 78),
        ('h2', 190, 96, 62, 48, 83),
        ('h2', 190, 144, 65, 48, 88),
        ('h2', 191, 0, 59, 48, 91),
        ('tim', 191, 0, 43, 48, 77),
    ):
        s.add(part, b, p, key, length, level)
