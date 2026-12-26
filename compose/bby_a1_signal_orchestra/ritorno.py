"""IV. Ritorno, bars 192–241. Let the tenor gradually displace the descant."""


def _call(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b in (194, 197):
        # Leave the whole upper register to the soloist after each downbeat.
        if n.hand:
            s.play(n, 'vc' if n.top else 'cb', 74 if not p else 56, style='short')
        elif not p:
            s.play(n, 'v1' if n.top else 'h1', 81 if n.top else 66)
        else:
            s.play(n, 'sv', 71 - abs(p - 96) // 9, length=12 if p >= 168 else None)
    elif n.hand:
        if b in (192, 195) and p < 96:
            # Interlock basses and cellos, with the weight on the lower G.
            s.play(n, 'cb' if k == 31 else 'vc', 87 if p % 48 == 0 else 76,
                   style='short')
            s.play(n, 'hp', 77 if p % 48 == 0 else 67)
        elif k < 40:
            s.play(n, 'cb', 72, length=96 if b != 196 else 48)
        else:
            s.play(n, 'vc', 63 if p % 48 == 0 else 52)
    elif n.top and not (b in (193, 196) and p == 72):
        s.play(n, 'v1', 84 if p == 0 else 79)
        if b >= 195:
            s.play(n, 'ob', 65)
    else:
        s.play(n, 'h1' if b in (192, 195) else 'va', 68 if p != 72 else 52)


def _recede(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b == 204:
        s.play(n, 'hp', 62 if p % 48 == 0 else 54)
        if not n.hand:
            s.play(n, 'fl', 45 + (p - 144) // 3)
    elif n.hand:
        if k < 43 or (p <= 48 and (b, k) in ((198, 43), (198, 44), (200, 43))):
            part = 'cb'
        elif b == 199 and p == 48 and k == 53:
            part = 'bn'
        elif b in (198, 199) and k == 56 and p <= 48:
            part = 'va'
        else:
            part = 'vc'
        s.play(n, part, (66 if not p else 56) - max(0, b - 200) * 3)
    elif b >= 201:
        # Stillness around the held D–B-flat–C. In 202 the clarinet's
        # rising sixth should be heard through both sustained string notes.
        if not p and n.top:
            s.play(n, 'v1', 77 - (b - 201) * 7)
        else:
            s.play(n, 'cl', (70 if b == 202 and p <= 24 else 61) - p // 16)
    elif b == 200 and p:
        s.play(n, 'ob', 61 if p < 144 else 54, style='short' if p >= 168 else 'arco',
               length=12 if p >= 168 else None)
    else:
        s.play(n, 'v1' if n.top else 'v2', 75 if n.top else 58)


# The pianist lets go of each sung note to make the next turn. For a bow
# the tune can continue through the turn, especially under the third C.
_MARCH_LENGTHS = {
    205: {0: 72, 72: 24}, 206: {96: 72},
    207: {0: 72, 72: 24}, 208: {96: 72},
    209: {0: 72, 72: 24}, 210: {96: 72},
    211: {48: 96}, 212: {0: 96},
}


def _march(s, n):
    b, p, k = n.bar, n.pos, n.key
    if n.hand:
        if n.lead:
            desk = 'vc' if b < 209 else 'va' if b < 211 else 'v2'
            pulse = {0: 3, 72: -1, 96: 0, 144: 2}.get(p, 0)
            stroke = 'short' if b in (205, 209) and p else 'arco'
            level = 74 if desk == 'vc' and stroke == 'arco' else 80
            s.play(n, desk, level + pulse, style=stroke, length=_MARCH_LENGTHS[b].get(p, 48))
            if b in (205, 209) or (b in (206, 210) and not p):
                s.play(n, 'hp', 69 + pulse, length=12 if p == 96 else 24)
        elif k <= 41 and p % 96 == 0:
            s.play(n, 'cb', 59, length=96)
        else:
            s.play(n, 'hp', 54 if p % 48 else 60)
    elif b in (206, 208, 210) and p >= 120:
        s.play(n, 'fl', {120: 53, 144: 57, 168: 46}[p],
               style='short' if b == 206 and p != 120 else 'arco')
    elif b < 209:
        # The right thumb is another instrument. In 205 it leaves the
        # third repeated C to the cello, giving E-flat to the viola.
        if b == 206 and p == 0 and k == 67:
            s.play(n, 'v2', 45)
        elif n.top and (b == 208 or p != 96):
            s.play(n, 'cl', 52)
        else:
            s.play(n, 'va', 62)
    elif b < 211:
        descant = n.top and (b != 209 or p != 96)
        s.play(n, 'ob' if descant else 'cl', 53 if descant else 45)
    else:
        s.play(n, 'v1' if n.top else 'cl', 62 if n.top else 52)


def _run(s, n):
    if n.bar == 213:
        if n.hand:
            s.play(n, 'vc' if n.top else 'cb', 56)
        elif n.pos:
            s.play(n, 'cl', 66 - n.pos // 10)
        else:
            s.play(n, 'v1' if n.top else 'v2', 61 if n.top else 76)
    elif n.hand:
        s.play(n, 'bn', 56 + n.pos // 10)
    else:
        s.play(n, 'fl', 45)


# The two Gs on one and two were separate attacks even when hidden in
# the piano's eighth notes. Let C carry over to the next bar both times.
_CANTILENA = {
    (215, 96): 144, (217, 0): 168, (218, 96): 144, (220, 0): 144,
    (221, 96): 96, (223, 0): 144, (224, 48): 96, (225, 0): 96,
}


def _inner_call(s, n):
    b, p, k = n.bar, n.pos, n.key
    if n.hand:
        if n.lead and (b != 226 or not p):
            # Change colour at the rests in the cantilena. Carry the
            # last four notes of the ascent right into the violin tips.
            part = 'cl' if b <= 217 else 'va' if b <= 220 else 'v2'
            level = 85 if b <= 217 else 77 if b <= 220 else 75 + (b - 221) * 3
            s.play(n, part, level + (2 if p == 0 else 0),
                   length=_CANTILENA.get((b, p), 48))
            # Give the clarinet's low pickup a core, then let the horn
            # fall away while C still sounds inside the rocking figure.
            if b == 215:
                s.play(n, 'h1', 61 if p < 96 else 55, length=48)
        elif b == 226:
            s.play(n, 'va' if k <= 62 else 'cl', 65 if p % 48 == 0 else 51)
        elif k <= 48 and p == 0:
            s.play(n, 'cb' if k == 43 else 'vc', 59, length=96 if k == 43 else 48)
        else:
            s.play(n, 'hp', 59 if p % 48 == 0 else 51)
    elif b <= 216:
        # The upper octave of the call sits under the rocking fifth.
        s.play(n, 'v2' if n.length > 24 and k <= 74 else 'v1',
               58 if n.length > 24 else 49)
    elif b == 217:
        s.play(n, 'v2' if k == 67 and not p else 'fl', 57)
    elif b <= 220 or b == 223:
        descant = b == 220 or (n.top and (n.length > 24 or (k >= 79 and (b, p) != (223, 96))))
        if descant:
            s.play(n, 'v1', 57 if p % 48 == 0 else 51)
        else:
            s.play(n, 'cl', 59 if p % 48 == 0 else 47)
    else:
        level = 58 + (b - 221) * 3 - (6 if p % 48 else 0)
        if b == 226:
            level -= p // 8
        s.play(n, 'fl' if n.top else 'cl', level)


def _rise(s, n):
    b, p, k = n.bar, n.pos, n.key
    level = 68 + (b - 227) * 3
    if n.hand:
        if b == 234 and not n.top:
            s.play(n, 'cb', 86, length=96)
        else:
            s.play(n, 'vc', level - (1 if p % 96 == 0 else 7))
            if p % 96:
                s.play(n, 'hp', level - 11)
    elif b < 231:
        if n.lead:
            repeat = b == 227 and p > 0
            s.play(n, 'h1', level + (17 if b == 227 else 7))
            s.play(n, 'va', level + 5, style='short' if repeat else 'arco')
        else:
            s.play(n, 'ob', level - 14, length=12 if (b, p) == (230, 168) else None)
    elif n.lead:
        s.play(n, 'v1', min(88, level + 5))
        s.play(n, 'ob' if b < 233 else 'fl', level - 10)
    else:
        s.play(n, 'va' if b == 234 and k == 67 else 'v2', level - 12)


def _finale(s, n):
    b, p, k = n.bar, n.pos, n.key
    if b == 241:
        # Bring the winds in on the second sixteenth, so that two quick
        # attacks have distinct colours through the resonance of the hall.
        level = {0: 86, 12: 104, 24: 85, 48: 90, 72: 105}[p]
        bowed, wind = {60: ('vc', 'h1'), 72: ('v2', 'tpt'), 84: ('v1', 'fl')}[k]
        length = 12 if p < 24 else 24
        if p != 12:
            s.play(n, bowed, level, style='short', length=length)
        if p:
            s.play(n, wind, level, style='short', length=length)
    elif n.hand:
        if b == 235:
            s.play(n, 'v2' if k == 63 else 'va' if k >= 58 else 'vc', 78)
        elif b == 240:
            s.play(n, 'va', 66)
            s.play(n, 'h1', 62)
        else:
            # Crest each roll on four, then let the short low note turn
            # back. Harp connects the bow changes as the figure climbs.
            level = 90 + (b - 236) * 2 - (5 if p % 48 else 0)
            s.play(n, 'va' if 96 <= p <= 144 else 'vc', level)
            s.play(n, 'hp', level - 7)
    elif n.lead:
        s.play(n, 'v1', 83 if b != 239 else 86)
        s.play(n, 'fl', 63 if b != 239 else 68)
    elif b == 235 and k == 79:
        s.play(n, 'cl', 68)
    elif b == 237:
        s.play(n, 'v2', 91)
    elif b == 238 and k > 74:
        s.play(n, 'ob', 81)
    else:
        s.play(n, 'h1' if b <= 236 else 'tpt' if b == 239 and k == 72 else 'v2', 85)


def arrange(s):
    for n in s.notes:
        if n.bar <= 197:
            _call(s, n)
        elif n.bar <= 204:
            _recede(s, n)
        elif n.bar <= 212:
            _march(s, n)
        elif n.bar <= 214:
            _run(s, n)
        elif n.bar <= 226:
            _inner_call(s, n)
        elif n.bar <= 234:
            _rise(s, n)
        else:
            _finale(s, n)

    # The lower horn opens into the third on the second call. The
    # answering soloist should have no sustained sound beneath it.
    s.add('h2', 192, 96, 51, 144, 52)
    s.add('h2', 193, 48, 55, 48, 55)
    s.add('h2', 193, 96, 53, 96, 53)
    s.add('h2', 195, 96, 51, 144, 58)
    s.add('h2', 196, 48, 58, 48, 60)
    s.add('h2', 196, 96, 55, 96, 64)
    s.add('v2', 195, 96, 67, 96, 55)
    s.add('v2', 196, 0, 63, 48, 58)
    s.add('v2', 196, 48, 65, 48, 60)
    s.add('v2', 196, 96, 67, 48, 63)
    s.add('v2', 196, 144, 63, 48, 56)
    s.add('va', 198, 48, 58, 48, 54)
    s.add('va', 198, 96, 60, 144, 57)
    s.add('va', 199, 96, 55, 48, 58)
    s.add('va', 199, 144, 56, 48, 55)
    s.add('va', 200, 0, 55, 72, 60)
    s.add('v2', 201, 0, 58, 96, 53)
    s.add('v2', 201, 96, 55, 96, 52)
    s.add('v2', 202, 0, 63, 144, 50)
    s.add('v2', 203, 0, 55, 96, 45)

    # A contrary bass under the answer. Withdraw it for the two-bar
    # descent, where the clarinet and bassoon are on their own.
    s.add('bn', 205, 96, 43, 96, 45)
    s.add('bn', 206, 0, 48, 96, 53)
    s.add('bn', 206, 96, 39, 96, 50)
    s.add('bn', 207, 0, 46, 144, 50)
    s.add('bn', 207, 144, 48, 48, 54)
    s.add('bn', 208, 0, 43, 48, 54)
    s.add('bn', 208, 48, 41, 48, 48)
    s.add('vc', 209, 0, 48, 144, 55)
    s.add('vc', 209, 144, 46, 48, 52)
    s.add('vc', 210, 0, 39, 96, 55)
    s.add('vc', 210, 96, 36, 96, 54)
    s.add('vc', 211, 0, 46, 144, 57)
    s.add('vc', 211, 144, 48, 48, 59)
    s.add('vc', 212, 0, 46, 96, 55)
    s.add('vc', 212, 96, 41, 96, 53)

    # A low string pedal catches the resonance of each G–G–C. In the
    # higher reply let the bass move in contrary motion below the flute.
    s.add('vc', 215, 96, 36, 96, 58)
    s.add('vc', 216, 0, 39, 96, 53)
    s.add('vc', 216, 96, 46, 96, 56)
    s.add('vc', 218, 96, 36, 96, 56)
    s.add('vc', 219, 96, 46, 96, 50)
    s.add('vc', 221, 0, 44, 48, 52)
    s.add('vc', 221, 48, 43, 48, 53)
    s.add('vc', 221, 96, 41, 144, 55)
    s.add('vc', 222, 48, 48, 48, 52)
    s.add('vc', 222, 96, 44, 96, 51)
    s.add('vc', 223, 0, 43, 144, 54)
    s.add('vc', 223, 144, 44, 48, 55)
    s.add('vc', 224, 0, 43, 48, 59)
    s.add('vc', 224, 48, 41, 96, 55)
    s.add('vc', 224, 144, 39, 48, 60)
    s.add('vc', 225, 0, 41, 96, 62)
    s.add('vc', 225, 96, 44, 96, 65)
    s.add('vc', 226, 0, 43, 192, 70)
    s.add('h1', 225, 0, 60, 96, 59)
    s.add('h1', 225, 96, 63, 96, 62)
    s.add('h1', 226, 0, 62, 48, 68)
    s.add('h1', 226, 48, 60, 48, 62)
    s.add('h1', 226, 96, 59, 72, 54)

    # Maintain the impulse of each cello roll, with increasingly
    # independent basses and a high line slowly rising from G to B-flat.
    for bar, low, high in [(227, 36, 36), (228, 31, 36), (229, 29, 34),
                           (230, 38, 34), (231, 32, 34), (232, 36, 32),
                           (233, 29, 32), (234, 31, None)]:
        level = 56 + 3 * (bar - 227)
        s.add('cb', bar, 0, low, 96, level)
        if high:
            s.add('cb', bar, 96, high, 96, level + 2)
    s.add('v2', 228, 0, 67, 144, 47)
    s.add('v2', 229, 0, 68, 72, 54)
    s.add('v2', 229, 72, 70, 120, 56)
    s.add('v2', 230, 0, 70, 96, 55)
    s.add('v2', 230, 96, 65, 96, 54)
    s.add('h2', 231, 0, 56, 96, 63)
    s.add('h2', 231, 96, 58, 96, 66)
    s.add('h2', 232, 0, 60, 96, 67)
    s.add('h2', 232, 96, 63, 96, 68)
    s.add('h1', 233, 0, 65, 48, 70)
    s.add('h1', 233, 48, 65, 48, 72)
    s.add('h1', 233, 96, 68, 96, 76)
    s.add('h1', 234, 0, 67, 168, 80)
    s.add('bn', 234, 0, 50, 96, 68)
    s.add('bn', 234, 96, 53, 96, 73)

    # Keep the two inner parts audible through the summit. The horns
    # take the sixth at 237, then F-sharp falls to F and resolves to E-flat.
    s.add('cb', 235, 0, 36, 96, 83)
    s.add('cb', 235, 96, 34, 48, 82)
    s.add('cb', 235, 144, 39, 48, 84)
    s.add('cb', 236, 0, 34, 192, 85)
    s.add('cb', 237, 0, 39, 192, 88)
    s.add('cb', 238, 0, 38, 96, 90)
    s.add('cb', 238, 96, 31, 96, 94)
    s.add('cb', 239, 0, 36, 336, 94)
    s.add('h2', 235, 0, 60, 96, 70)
    s.add('h2', 235, 96, 58, 48, 72)
    s.add('h2', 235, 144, 63, 48, 77)
    s.add('h2', 236, 0, 65, 144, 73)
    s.add('h1', 237, 0, 63, 24, 72)
    s.add('h1', 237, 24, 72, 72, 80)
    s.add('h1', 237, 96, 70, 48, 77)
    s.add('h1', 237, 144, 68, 48, 75)
    s.add('h1', 238, 0, 66, 96, 82)
    s.add('h1', 238, 96, 65, 96, 84)
    s.add('h1', 239, 0, 63, 192, 87)
    s.add('h2', 238, 0, 57, 96, 76)
    s.add('h2', 238, 96, 59, 96, 82)
    s.add('h2', 239, 0, 60, 144, 86)
    s.add('tbn', 238, 0, 50, 96, 78)
    s.add('tbn', 238, 96, 43, 96, 81)
    s.add('tbn', 239, 0, 48, 192, 88)
    s.add('tim', 235, 0, 36, 96, 79)
    s.add('tim', 238, 96, 43, 96, 86)
    s.add('tim', 239, 0, 36, 144, 94)
    s.add('cym', 239, 0, 60, 192, 74)
    for p, length, level in [(0, 12, 86), (12, 12, 97), (24, 24, 80),
                             (48, 24, 86), (72, 24, 103)]:
        s.add('va', 241, p, 60, length, level, 'short')
        s.add('cb', 241, p, 36, length, level, 'short')
        s.add('tbn', 241, p, 48, length, level, 'short')
        s.add('hp', 241, p, 72, length, level)
    s.add('tim', 241, 0, 36, 24, 79)
    s.add('tim', 241, 72, 36, 24, 92)
