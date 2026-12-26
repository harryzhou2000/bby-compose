"""The descending bridge, II, Risposta and Scarlet Scarf, bars 50–111."""


def arrange(s):
    chords = {}
    for n in s.notes:
        if n.bar < 62:
            _bridge(s, n)
        elif n.bar < 94:
            if not n.hand:
                _tenor(s, n)
            else:
                chords.setdefault((n.bar, n.pos), []).append(n)
        elif n.bar < 98:
            _risposta(s, n)
        else:
            _scarf(s, n)

    for (bar, pos), chord in chords.items():
        chord.sort(key=lambda n: n.key)
        if 77 <= bar <= 83 or bar in (85, 93):
            _rolling(s, bar, pos, chord)
        else:
            _resonance(s, bar, pos, chord)

    # The falling bass comes to the surface three times. First let it run
    # against the two reeds. The light bow on G opens out into C7.
    for bar, key, level in [(50, 48, 61), (51, 46, 59), (52, 44, 56), (53, 43, 54)]:
        s.add('vc', bar, 0, key, 192, level)
    s.add('va', 53, 72, 60, 72, 46)
    s.add('bn', 56, 96, 53, 96, 46)
    s.add('bn', 57, 0, 43, 144, 49)
    # The seconds descend through the held thirds, leaving B exposed.
    s.add('v2', 58, 96, 70, 96, 49)
    s.add('v2', 59, 0, 68, 96, 51)
    s.add('v2', 59, 96, 65, 96, 52)
    s.add('v2', 60, 0, 63, 96, 48)
    s.add('v2', 60, 96, 60, 96, 46)

    # Lean into the long cello notes with a single bow in the seconds.
    s.add('cb', 62, 0, 43, 96, 60)
    s.add('v2', 63, 48, 67, 96, 47)
    s.add('v2', 63, 144, 65, 48, 46)
    s.add('v2', 64, 0, 68, 120, 47)
    s.add('v2', 65, 48, 67, 96, 49)
    s.add('v2', 65, 144, 63, 48, 50)
    # D–E-flat–C–G at half speed against the held G of the upper voice.
    s.add('cl', 68, 0, 74, 48, 55)
    s.add('cl', 68, 48, 75, 48, 58)
    s.add('cl', 68, 96, 72, 48, 52)
    s.add('cl', 68, 144, 67, 48, 50)
    # The low B-flat–A-flat–G crosses the held C at the end of the phrase.
    # Hold the bottom of each open fifth through the five repeated Cs.
    s.add('v2', 69, 0, 65, 96, 53)
    s.add('v2', 69, 96, 62, 96, 51)
    s.add('v2', 70, 0, 63, 96, 54)
    s.add('v2', 70, 96, 62, 96, 51)
    s.add('v2', 71, 0, 63, 96, 48)
    s.add('v2', 71, 96, 62, 72, 47)
    for bar, key in [(72, 67), (73, 58), (74, 63), (75, 62)]:
        s.add('v2', bar, 0, key, 168, 54 if bar < 74 else 57)
    s.add('v2', 76, 0, 63, 96, 52)
    # Let the flute colour the tied notes, leaving the second C in bar 77
    # and the E-flat in 79 to the rising viola and oboe.
    s.add('fl', 77, 48, 79, 48, 45)
    s.add('fl', 77, 96, 75, 24, 44)
    s.add('fl', 79, 48, 80, 48, 50)
    s.add('fl', 79, 96, 75, 24, 46)
    s.add('v2', 81, 0, 61, 96, 49)
    s.add('v2', 81, 96, 60, 96, 50)
    s.add('v2', 82, 0, 63, 144, 53)
    s.add('v2', 82, 144, 65, 48, 55)
    s.add('v2', 83, 0, 68, 144, 57)
    s.add('v2', 83, 144, 72, 96, 60)
    s.add('v2', 84, 48, 67, 96, 56)
    s.add('v2', 84, 144, 71, 48, 57)
    s.add('v2', 85, 0, 67, 96, 55)
    s.add('v2', 85, 96, 65, 72, 53)

    # The last four pairs of chords are a small crescendo in their own
    # right. Save the violins' upper octave for the leap in the title.
    s.add('v2', 86, 72, 67, 120, 59)
    s.add('v2', 87, 72, 65, 96, 58)
    s.add('v2', 88, 0, 68, 48, 57)
    s.add('v2', 88, 48, 70, 48, 61)
    s.add('v2', 88, 96, 72, 96, 65)
    s.add('v2', 89, 0, 72, 96, 65)
    s.add('v2', 89, 96, 71, 96, 68)
    s.add('v2', 90, 0, 67, 72, 61)
    s.add('v2', 90, 72, 72, 24, 67)
    s.add('v2', 90, 96, 70, 84, 63)
    s.add('h1', 91, 0, 60, 96, 62)
    s.add('h1', 91, 96, 58, 96, 61)
    s.add('h1', 92, 0, 55, 168, 53)
    # Let the low strings take the weight below the high answer.
    s.add('va', 94, 0, 63, 144, 55)
    s.add('va', 94, 144, 62, 48, 52)
    s.add('va', 95, 0, 63, 192, 50)
    s.add('va', 96, 0, 63, 96, 54)
    s.add('va', 96, 96, 62, 96, 49)
    s.add('va', 97, 0, 60, 96, 44)

    # Shade the oboe with a quiet descent in the second violins.
    s.add('v2', 102, 96, 75, 96, 40)
    s.add('v2', 103, 0, 72, 96, 43)
    s.add('v2', 103, 96, 63, 96, 41)
    s.add('v2', 104, 0, 62, 96, 40)
    s.add('v2', 104, 96, 60, 96, 42)
    s.add('v2', 105, 0, 65, 144, 42)
    s.add('v2', 106, 48, 63, 144, 46)
    s.add('v2', 107, 0, 62, 96, 44)
    s.add('v2', 107, 96, 63, 96, 45)
    s.add('v2', 108, 0, 65, 144, 48)
    s.add('v2', 108, 144, 62, 48, 54)
    s.add('v2', 109, 0, 67, 96, 53)
    s.add('v2', 109, 96, 62, 48, 49)
    s.add('v2', 109, 144, 63, 48, 45)
    s.add('v2', 110, 0, 60, 144, 43)


def _bridge(s, n):
    b, p = n.bar, n.pos
    if n.hand:
        if b >= 54 and (p == 0 or (p == 96 and b in (54, 55, 59, 60))):
            span = 96 if b in (54, 55, 59, 60) else 168
            if b == 55 and p == 96:
                span = 48  # Leave the E-flat of the counterline in the clear.
            s.play(n, 'vc', n.velocity + 12, length=span)
        else:
            s.play(n, 'hp' if b < 58 or b == 61 else 'bn', n.velocity + 20)
    elif n.top:
        lead = 'ob' if b < 54 else 'cl'
        s.play(n, lead, n.velocity + (3 if lead == 'ob' else 10))
    else:
        s.play(n, 'cl' if b in (50, 51) else 'va', n.velocity // 2 + 24)


def _tenor(s, n):
    b, p = n.bar, n.pos
    if not n.lead:
        part = 'cl' if 77 <= b <= 85 else 'v2' if b >= 91 else 'h1'
        s.play(n, part, 57 if b < 83 else 61)
        return

    # Let the cellos bow the main line. A light viola edge gives the repeated
    # notes definition without adding a separate pulse underneath them.
    level = n.velocity + 9
    if b < 76 or (b == 76 and p == 0) or 86 <= b < 90:
        # The second tap of the first five is a detached sixteenth.
        span = 12 if (b, p) == (72, 36) else None
        s.play(n, 'vc', level - (4 if b < 72 else 0), length=span)
        if b in (65, 66, 69, 70, 75, 88, 89):
            s.play(n, 'va', level - 15)
        elif b in (62, 64) and p >= 144:
            s.play(n, 'va', level - 9, style='short')
        elif b in (72, 73, 74, 86, 87):
            style = 'short' if n.length <= 18 else 'arco'
            s.play(n, 'va', level - 8, style=style, length=span)
            if b in (73, 87) and p < 72:
                # A harp attack outlines the G without moving the line upward.
                s.play(n, 'hp', 67 if p == 36 else 58,
                       length=48 if (b, p) == (73, 48) else None)
    elif b < 90:
        # Sound the pickups distinctly, then let the viola carry the
        # long notes on its own after the reed's initial breath.
        pickup = b in (76, 78) and p >= 144
        s.play(n, 'va', level + (9 if pickup else 0))
        if b < 80:
            s.play(n, 'ob', level - (5 if pickup else 21),
                   length=72 if not p else None)
        elif b >= 83:
            s.play(n, 'v1', level - 15)
    else:
        s.play(n, 'va', level)
        s.play(n, 'v1', level - 14, shift=12)


def _resonance(s, b, p, chord):
    # The bass sustains the roots below a moving bassoon and second horn.
    # The short answers sit inside that sound, with no drum reinforcement.
    weight = 5 if b >= 86 or 72 <= b <= 75 else 2
    root = chord[0]
    low_root = root.key <= 39 and p != 168 and (b, p) != (74, 96)
    if low_root or (p == 96 and b in (62, 64, 67, 76)):
        hold = 96
        if 72 <= b <= 75 or b in (84, 86, 87, 92):
            hold = 192
        elif b in (63, 66, 68):
            hold = 144
        elif (b in (62, 64) and p >= 96) or (b == 88 and p < 96):
            hold = 48
        s.play(root, 'cb', 44 + root.velocity // 2 + weight, length=hold)
        chord = chord[1:]
    for index, n in enumerate(chord):
        level = 38 + n.velocity // 2 + weight
        if index == 2:
            s.play(n, 'hp' if b in (68, 84) else 'cl', level - 4)
        elif index == 1:
            s.play(n, 'h2', level)
        elif 72 <= b <= 75 or b in (86, 87):
            # The bassoon holds the open fifth through the chord changes.
            if p == 0:
                s.play(n, 'bn', level + 3, length=168)
            else:
                s.play(n, 'hp', level + 4)
        elif b in (84, 90, 91, 92):
            s.play(n, 'vc', level)
        elif b in (64, 67, 69, 71) and p >= 144:
            s.play(n, 'hp', level + 2)
        else:
            s.play(n, 'bn', level + 2)


def _rolling(s, b, p, chord):
    if p == 0 or (p == 96 and b in (80, 83)):
        root = chord[0]
        hold = 144 if b in (77, 78, 79, 82) else 96
        s.play(root, 'cb', 42 + root.velocity // 2, length=hold)
        chord = chord[1:]
    for n in chord:
        if not n.top:
            s.play(n, 'bn', 34 + n.velocity // 2)
        else:
            s.play(n, 'vc', 44 + n.velocity // 2)
            if b in (77, 79, 81, 85, 93):
                s.play(n, 'hp', n.velocity // 2 + 42, shift=12 if b == 85 else 0)


def _risposta(s, n):
    b, p = n.bar, n.pos
    if n.hand:
        if p == 0 or (b == 96 and p == 96):
            part = 'cb' if n.key <= 39 else 'vc' if n.top else 'bn'
            length = 96 if b >= 96 else 144 if b == 94 else 192
            s.play(n, part, n.velocity // 2 + 35, length=length)
        elif b == 94 and p == 144 and not n.top:
            s.play(n, 'vc', 49, length=48)
        else:
            s.play(n, 'hp', n.velocity + 38)
    elif n.top:
        s.play(n, 'v1' if b < 97 or p == 0 else 'v2', n.velocity + 8)
        if b == 94 or (b == 95 and not p):
            s.play(n, 'fl', n.velocity - 12)
    else:
        s.play(n, 'v2', n.velocity // 2 + 25)


def _scarf(s, n):
    b, p, k = n.bar, n.pos, n.key
    if not n.hand:
        if n.top:
            part = 'cl' if b < 102 or b >= 109 else 'ob' if b < 105 else 'va'
            lift = {'cl': 2 if b == 109 else 10 if b >= 110 else 7, 'ob': -3, 'va': 12}[part]
            s.play(n, part, n.velocity + lift)
        elif b == 102 and k == 63:
            s.play(n, 'cl', 44)
        else:
            s.play(n, 'va' if b < 105 or b >= 109 else 'cl', 45)
    elif b <= 101:
        if b == 100 and p == 96 and k == 51:
            s.play(n, 'bn', 43, length=144)
        elif k in (55, 56) or (b, p, k) in ((100, 0, 48), (101, 48, 50)):
            s.play(n, 'hp', n.velocity + 21)
        else:
            s.play(n, 'vc', n.velocity + 23)
    elif p == 0:
        s.play(n, 'vc', n.velocity + 15, length=96 if b in (103, 108, 111) else 144)
    elif b == 103 and p == 96 and k == 51:
        s.play(n, 'vc', 48)
    elif b == 111 and p >= 144:
        s.play(n, 'vc', 41 if p == 144 else 38)
    else:
        s.play(n, 'hp', n.velocity + 21)
