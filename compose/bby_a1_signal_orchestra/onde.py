"""III. Onde, bars 112–143. One current of semiquavers, two singing registers."""


def arrange(s):
    # Keep each breath of the tune together, even where it crosses hands.
    # Answers specify when to hand over and who takes the next phrase.
    calls = {
        112: ('vc', 85), 113: ('vc', 82), 114: ('vc', 81), 115: ('ob', 72),
        116: ('cl', 80), 117: ('ob', 73), 118: ('cl', 78), 119: ('h1', 89),
        120: ('v1', 76),
        122: ('va', 90), 123: ('va', 88), 124: ('ob', 76), 125: ('ob', 77),
        126: ('ob', 79), 127: ('v1', 84), 128: ('cl', 79), 129: ('h1', 94),
        130: ('ob', 79), 131: ('fl', 80), 132: ('cl', 80), 133: ('v1', 84),
        134: ('v1', 79),
        136: ('v2', 85), 137: ('v2', 86), 138: ('vc', 91), 139: ('vc', 88),
        140: ('v1', 85), 141: ('v1', 83), 142: ('v1', 81),
    }
    answers = {
        114: (144, 'ob', 72), 115: (120, 'cl', 80), 117: (120, 'cl', 81),
        119: (96, 'bn', 90), 123: (96, 'cl', 88), 124: (72, 'va', 88),
        126: (144, 'v1', 87), 127: (120, 'cl', 78), 128: (144, 'h1', 91),
        129: (120, 'va', 86), 131: (120, 'ob', 80), 132: (144, 'ob', 83),
        136: (96, 'vc', 88), 137: (96, 'vc', 88), 138: (96, 'h1', 88),
        139: (96, 'h1', 86),
    }

    # The pedal in the piano edition lets these notes carry across a change
    # of hand. Give them their full values, lifting for the short second G.
    hold = {
        (113, 0): 120, (114, 0): 120, (115, 0): 120, (116, 0): 144,
        (118, 0): 144, (120, 0): 144, (123, 144): 36, (124, 144): 36,
        (125, 96): 48, (126, 0): 120, (127, 0): 120, (127, 168): 24,
        (128, 0): 96, (129, 0): 120, (130, 24): 120, (131, 24): 96,
        (131, 144): 36, (132, 0): 144, (134, 48): 240,
        (136, 144): 36, (137, 144): 36,
        (142, 0): 96,
    }

    def sing(n):
        b, p = n.bar, n.pos
        part, level = calls[b]
        if b in answers and p >= answers[b][0]:
            _, part, level = answers[b]
        d = hold.get((b, p), max(12, 12 * round(n.length / 12)))
        level += (2 if p % 48 == 0 else -2)
        if b == 138 and p == 168:
            level += 4  # Bring the final C through the descending violins.
        s.play(n, part, level, length=d)
        # Let the flute catch the dotted F–G–F, the crests of the swells
        # and the start of the final descent. Leave space between them.
        if b in (122, 123, 124) and part == 'va':
            s.play(n, 'h1', level - 18, length=d)
            if b == 123:
                s.play(n, 'fl', level - 23, 12, length=d)
        elif (b == 126 and p >= 144) or (b == 127 and p == 0):
            s.play(n, 'fl', level - 15, length=d)
        elif (b == 128 and p >= 144) or (b == 129 and p == 0):
            s.play(n, 'v2', level - 21, length=d)
        elif (b == 133 and p >= 96) or b == 134:
            s.play(n, 'fl', level - 22, length=min(48, d))
        elif b in (136, 137) and part == 'v2':
            s.play(n, 'ob', level - 18, length=d)
        elif b in (138, 139):
            s.play(n, 'va', level - 14, length=d)
        elif b == 140:
            if p < 96:
                s.play(n, 'fl', level - 24, length=d)
                s.play(n, 'v2', level - 14, -12, length=d)
        elif b == 142:
            s.play(n, 'v2', level - 12, -12, length=d)

    # Catch the low octave on the bow. End it before the changes of harmony
    # (especially the quick A-flat, B-flat, E-flat bass in 138).
    bass_length = {
        112: 144, 113: 144, 114: 144, 115: 144, 117: 96,
        118: 96, 120: 144, 121: 96, 125: 144, 126: 144, 127: 144,
        129: 144, 130: 144, 133: 96, 134: 96, 138: 48, 139: 96, 140: 144,
        141: 96, 142: 144,
    }
    # Each row governs a complete sweep. Short bows take over in the middle
    # register, then the harp or a high wind traces the return journey.
    upper = {
        112: 'hp', 113: 'v2', 114: 'hp', 115: 'v2', 116: 'fl', 117: 'hp',
        118: 'v2', 119: 'v2', 120: 'hp', 121: 'v2',
        123: 'v2', 124: 'hp', 125: 'hp', 126: 'v2', 127: 'hp', 128: 'v2',
        129: 'hp', 130: 'hp', 131: 'v2', 132: 'v2', 135: 'hp',
        136: 'hp', 137: 'hp', 138: 'v2', 139: 'hp', 142: 'hp', 143: 'hp',
    }
    # Follow each swell through both hands, even when the strings above
    # them open out into several octaves.
    ripple = (
        55, 67, 66, 69, 71, 69, 71, 65, 60, 59,      # 112–121
        72, 74, 71, 69, 71, 76, 70, 67, 63, 61,      # 122–131
        64, 73, 83, 82, 72, 73, 75, 79, 81, 82, 72, 52,  # 132–143
    )

    for n in s.notes:
        b, p, k = n.bar, n.pos, n.key
        if n.lead:
            sing(n)
            continue
        # The paired rising chords in 121 foreshadow the ones just before
        # Sviluppo. The low voice of the latter is left with the viola.
        if not n.hand and b in (121, 143) and p >= 48:
            s.play(n, 'cl' if n.top else 'va', (58 if b == 121 else 56 - p // 12),
                   length=48)
        elif b == 134 and not n.hand:
            s.play(n, 'v2', 73, length=240)
        elif b == 135 and n.hand and p >= 96:
            # Five strokes from the prelude, under the falling arpeggio.
            level = {96: 85, 108: 73, 120: 79, 144: 81, 168: 85}[p]
            s.play(n, 'va' if n.top else 'vc', level, style='short',
                   length=12 if p < 120 else 24)
        elif b in (136, 137) and not n.hand and 96 <= p <= 120:
            # Leave the remainder of each arpeggio to the harp.
            s.play(n, 'tpt', {96: 76, 108: 79, 120: 82}[p], style='short', length=12)
        elif b in (140, 141) and not n.hand:
            s.play(n, 'v2', 78 if b == 140 else 74)
        elif n.hand and p == 0 and not n.top:
            s.play(n, 'cb', min(79, n.velocity + 2), length=bass_length.get(b, 192))
        elif n.hand and p == 0 and b != 143:
            s.play(n, 'bn' if b <= 114 or b in (138, 139) else 'vc',
                   min(70, n.velocity + 2), length=48 if b in (121, 138) else 96)
        elif n.hand and b == 118 and p >= 96:
            s.play(n, 'vc' if n.top else 'cb', 65, length=48 if p == 96 else 24)
        elif n.hand and p == 96 and b in (117, 133, 134, 141):
            s.play(n, 'vc' if n.top else 'cb', 68, length=96)
        elif n.hand and p == 96 and b in (120, 125, 128, 130, 142):
            s.play(n, 'bn' if n.top else 'vc', 54, length=96 if b in (120, 142) else 48)
        elif n.hand and p == 96 and b in (138, 139):
            s.play(n, 'h2' if k == 56 else 'bn', 65, length=96)
        elif n.hand and n.length > 12:
            s.play(n, 'bn' if b == 114 else 'vc', 50 if b < 122 or b == 143 else 59)
        elif not n.hand:
            part = upper[b]
            # The pluck is most exposed as the line crosses above the
            # singer. Keep the surge in the lower stream of sixteenths.
            level = ripple[b - 112]
            if part == 'hp':
                level -= 12 if k >= 72 else 6
            if b in (120, 138, 142) and p >= 96:
                level -= (p - 96) // 6
            if part == 'v2':
                level -= 12 if b == 123 else 6
            s.play(n, part, level + (3 if p % 48 == 0 else -2),
                   style='arco' if part == 'hp' else 'short', length=12)
        else:
            # The lower stream moves to the inner strings as each arch rises.
            part = 'hp'
            if b in (112, 114, 115, 116, 117, 118, 119, 120, 127, 128, 130, 131, 132,
                     133, 134, 135) and 48 <= p < 96 and k >= 48:
                part = 'va'
            elif b == 126 and 96 <= p:
                part = 'va'
            elif (b in (133, 134) and p >= 144) or (b == 140 and 48 <= p < 144):
                part = 'va'
            level = ripple[b - 112] - ((p - 48) // 24 if b == 143 else 0)
            s.play(n, part, level + (2 if p % 48 == 0 else -2),
                   style='arco' if part == 'hp' else 'short', length=12)

    # Let the thirds and sevenths caught from the piano arpeggios linger
    # across the tune. Stagger the entries to keep the motion continuous.
    for part, bar, pos, key, length, level in (
        ('v2', 112, 96, 63, 48, 47), ('v2', 112, 144, 62, 48, 46),
        ('v1', 113, 36, 63, 108, 47), ('v1', 113, 144, 65, 48, 46),
        ('v1', 114, 0, 68, 120, 51), ('v2', 114, 36, 56, 108, 47),
        ('v1', 115, 0, 67, 120, 50), ('v1', 115, 144, 75, 48, 49),
        ('v1', 116, 0, 70, 144, 54), ('v2', 116, 48, 63, 120, 49),
        ('v1', 117, 0, 72, 192, 57), ('v2', 117, 48, 68, 72, 51),
        ('v1', 118, 0, 70, 144, 59), ('v1', 118, 144, 72, 48, 60),
        ('v1', 119, 0, 65, 96, 54), ('v1', 119, 96, 62, 96, 48),
        ('v2', 120, 0, 63, 144, 45),
        ('v1', 122, 0, 67, 96, 54), ('v1', 122, 96, 70, 96, 60),
        ('v1', 123, 0, 70, 96, 57), ('v1', 123, 96, 65, 72, 53),
        ('v2', 124, 0, 68, 120, 55), ('v2', 124, 120, 72, 72, 57),
        ('v1', 125, 0, 65, 144, 59), ('v1', 125, 144, 60, 48, 52),
        ('h2', 126, 0, 58, 144, 61), ('h2', 126, 144, 59, 48, 63),
        ('h2', 127, 0, 60, 144, 65), ('h2', 127, 144, 58, 48, 61),
        ('v2', 127, 72, 63, 72, 60), ('v2', 127, 144, 65, 48, 56),
        ('v1', 128, 0, 70, 144, 57), ('v1', 128, 144, 65, 48, 52),
        ('v1', 129, 0, 63, 96, 49), ('cb', 129, 144, 34, 48, 55),
        ('v2', 130, 0, 63, 120, 53), ('v2', 130, 144, 60, 48, 50),
        ('v1', 131, 0, 68, 144, 51), ('v1', 132, 0, 63, 144, 52),
        ('h1', 133, 0, 60, 96, 63), ('h1', 133, 96, 62, 96, 68),
        ('h2', 133, 48, 56, 144, 60), ('h2', 134, 0, 55, 192, 68),
        ('h1', 134, 0, 60, 96, 70), ('h1', 134, 96, 59, 96, 72),
        ('h1', 135, 0, 62, 96, 75), ('h2', 135, 0, 59, 144, 70),
        ('h1', 136, 0, 55, 144, 64), ('h1', 137, 0, 53, 144, 65),
        ('cb', 138, 48, 34, 48, 66), ('cb', 138, 96, 39, 96, 68),
        ('v1', 138, 0, 68, 48, 60), ('v1', 138, 48, 70, 48, 64),
        ('v1', 138, 96, 72, 96, 68), ('v1', 139, 0, 72, 96, 71),
        ('v1', 139, 96, 71, 96, 72), ('h2', 139, 96, 50, 96, 64),
        ('h1', 140, 0, 59, 72, 70), ('h1', 140, 72, 60, 24, 70),
        ('h1', 140, 96, 62, 48, 68), ('h1', 140, 144, 65, 48, 67),
        ('h1', 141, 0, 60, 96, 68), ('h1', 141, 96, 58, 96, 65),
        ('h1', 142, 0, 55, 96, 60), ('cl', 142, 0, 63, 144, 57),
    ):
        s.add(part, bar, pos, key, length, level)
