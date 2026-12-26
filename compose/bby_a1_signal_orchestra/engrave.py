"""Concert-pitch conductor’s score with a note-for-note MIDI proof."""
from collections import Counter, defaultdict
from itertools import pairwise

import mido

from bby_compose.cli import events, run, tool
from score import BAR, BEAT, STRINGS

LAST = 241
# Page turns follow the musical paragraphs. Pair systems until the last tutti.
SYSTEMS = (
    1, 5, 9, 15, 19, 24, 28, 33, 38, 42, 46,
    50, 56, 62, 67, 72, 77, 82, 86, 90, 94, 98, 105,
    112, 117, 122, 127, 132, 136, 140,
    144, 148, 152, 156, 160, 164, 168, 172, 176, 180, 184, 188,
    192, 198, 205, 209, 215, 221, 227, 231, 235,
)
PAGES = SYSTEMS[::2]
CLEFS = {
    'vc': {62: 'tenor', 77: 'bass', 86: 'tenor', 93: 'bass', 136: 'tenor', 140: 'bass'},
    'va': {77: 'treble', 86: 'alto', 90: 'treble', 94: 'alto',
           168: 'treble', 176: 'alto', 190: 'treble', 192: 'alto'},
    'h2': {62: 'bass', 94: 'treble'},
}
TEMPI = {
    1: ('Scintillante', 120), 9: ('Fanfara', 126), 17: ('I.  Marziale', 131),
    50: ('Interludio', 133), 58: ('Cantando', 132), 62: ('II.  Con moto', 136),
    94: ('Risposta', 132), 96: ('Largamente', 66), 98: ('Scarlet Scarf  ·  Lontano, molto legato', 116),
    112: ('III.  Onde', 96), 122: ('Più mosso', 106), 136: ('Pesante', 96),
    144: ('Sviluppo  ·  Sotto voce', 96), 148: ('Poco più mosso', 101),
    152: ('Cantabile', 108), 160: ('Agitato', 120), 164: ('Più mosso', 132),
    168: ('Con fuoco', 136), 176: ('Lontano', 80), 180: ('Poco più mosso', 92),
    184: ('Stringendo', 108), 186: ('', 120), 188: ('', 132), 190: ('', 144),
    192: ('IV.  Ritorno', 144),
}
BOOKMARKS = {
    1: 'Scintillante', 9: 'Fanfara', 17: 'I. Marziale', 50: 'Interludio',
    62: 'II. Con moto', 94: 'Risposta', 98: 'Scarlet Scarf', 112: 'III. Onde',
    144: 'Sviluppo', 152: 'Cantabile', 168: 'Con fuoco', 176: 'Lontano',
    184: 'Stringendo', 192: 'IV. Ritorno', 205: 'Il canto', 215: 'Risposta',
    235: 'Tutti',
}
# Longer arcs underneath the local accents, from the first attack in each bar.
HAIRPINS = {
    'v1': [(3, 4), (6, 7), (94, 97), (152, 156), (156, 159)],
    'v2': [(5, 7), (221, 225)], 'va': [(105, 108)],
    'vc': [(184, 188), (188, 191)], 'cb': [(235, 239)],
}
# Leave one group ready to pluck when there is no rest to change technique.
DESKS = {
    'vc': {26: 'odd desks', 27: 'pizz. (even desks)', 32: 'tutti arco'},
}
for _part in ('vc', 'cb'):
    DESKS.setdefault(_part, {}).update({
        192: 'odd desks', 194: 'pizz. (even desks)', 195: 'arco (odd desks)',
        197: 'pizz. (even desks)', 198: 'tutti arco',
    })
# Cues for individual desks. Give the hidden voice in IV a succession of entries.
CUES = {
    ('hp', 1): 'leggiero', ('fl', 3): 'con l’arpa', ('tpt', 9): 'sonoro',
    ('tpt', 15): 'brillante', ('ob', 18): 'cantando', ('cl', 28): 'leggiero',
    ('v1', 32): 'espressivo', ('ob', 50): 'dolce', ('vc', 62): 'in rilievo',
    ('va', 77): 'cantando', ('cl', 98): 'dolcissimo',
    ('vc', 112): 'il canto', ('va', 122): 'il canto', ('v1', 140): 'sonoro',
    ('ob', 144): 'semplice', ('v1', 152): 'cantando', ('bn', 160): 'incisivo',
    ('fl', 182): 'liberamente', ('v1', 192): 'deciso', ('cl', 202): 'dolce',
    ('vc', 205): 'il canto', ('va', 209): 'il canto', ('cl', 215): 'cantando',
    ('va', 218): 'risposta', ('h1', 227): 'in rilievo',
    ('v1', 235): 'a piena voce',
}
GROUPS = [
    [('fl', 'Flute', 'treble'), ('ob', 'Oboe', 'treble'), ('cl', 'Clarinet', 'treble'),
     ('bn', 'Bassoon', 'bass')],
    [('h1', 'Horn I', 'treble'), ('h2', 'Horn II', 'treble'), ('tpt', 'Trumpet', 'treble'),
     ('tbn', 'Trombone', 'bass')],
    [('tim', 'Timpani', 'bass'), ('bd', 'Bass drum', 'percussion'), ('cym', 'Cymbals', 'percussion'),
     ('gl', 'Glockenspiel', 'treble^15')],
    [('hp', '', 'treble'), ('hpBass', '', 'bass')],
    [('v1', 'Violins I', 'treble'), ('v2', 'Violins II', 'treble'), ('va', 'Violas', 'alto'),
     ('vc', 'Cellos', 'bass'), ('cb', 'Basses', 'bass_8')],
]

HEADER = r'''\version "2.26.0"
\language "english"
% All pitches sound as encoded. The octave clefs show conventional bass and glockenspiel parts.
% The two staves of the harp share a single rhythm. MIDI reproduces written lengths before releases.
\header {
  title = "Signal and Answer"
  subtitle = "Four statements for orchestra"
  composer = "Themes by Hiroshi Miyagawa"
  arranger = "After the BBY A1 piano arrangement"
  tagline = ##f
}
#(set-global-staff-size 13.5)
\paper {
  #(set-paper-size "a3")
  top-margin = 14\mm
  bottom-margin = 15\mm
  left-margin = 17\mm
  right-margin = 17\mm
  indent = 26\mm
  short-indent = 26\mm
  ragged-last = ##f
  ragged-last-bottom = ##f
  system-system-spacing.minimum-distance = #17
  system-separator-markup = \slashSeparator
  oddHeaderMarkup = \markup \unless \on-first-page
    \fill-line { \smallCaps "BBY A1" \italic "Signal and Answer" \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \oddHeaderMarkup
  oddFooterMarkup = \markup \fill-line { \small "Conductor’s score     ·     Concert pitch" }
  evenFooterMarkup = \oddFooterMarkup
}
'''
FOOT = r'''
% Include the rehearsal bookmarks in the PDF without printing an index page.
\paper { label-alist-table = #(toc-items) }
\score {
  \removeWithTag #'sound \ensemble
  \layout {
    \context {
      \Score
      barNumberVisibility = #all-bar-numbers-visible
      \override BarNumber.break-visibility = ##(#f #t #t)
      \override BarNumber.font-size = #0
      \override BarNumber.padding = #2
      \override MetronomeMark.padding = #3
      \override MetronomeMark.extra-offset = #'(2 . 1)
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/16)
    }
    \context {
      \Staff
      \RemoveAllEmptyStaves
    }
    \context {
      \StaffGroup
      \override StaffGrouper.staff-staff-spacing.basic-distance = #10
      \override StaffGrouper.staffgroup-staff-spacing.basic-distance = #12
    }
  }
}
\score {
  \removeWithTag #'print \ensemble
  \midi { \context { \Score midiChannelMapping = #'instrument } }
}
'''


def conductor(tempos):
    """Print guide tempos, retain the piano's local rubato to the microsecond in MIDI."""
    lines = [r'clock = {', r'  \time 4/4']
    clock = dict(tempos)
    for b in range(1, LAST + 1):
        if b in BOOKMARKS:
            lines.append(fr'  \tocItem \markup "{b}   {BOOKMARKS[b]}"')
        if b in TEMPI:
            title, q = TEMPI[b]
            lines.append(fr"""  \tag #'print {{ \tempo "{title}" 4 = {q} }}""")
        t = (b - 1) * BAR
        changes = [p for p in clock if t <= p < t + BAR]
        for pos, end in pairwise(sorted({t, *changes, t + BAR})):
            if pos in clock:
                lines.append(fr"""  \tag #'sound {{ \set Score.tempoWholesPerMinute = #(/ 15000000 {clock[pos]}) }}""")
            lines.append('  s1' if end - pos == BAR else f'  s1*{end-pos}/{BAR}')
        if b == LAST:
            lines.append(r'  \bar "|."')
        elif b + 1 in PAGES:
            lines.append(r'  \pageBreak')
        elif b + 1 in SYSTEMS:
            lines.append(r'  \break \noPageBreak')
        else:
            lines.append(r'  \noBreak')
    return '\n'.join([*lines, '}'])


def pitch(n):
    octave, pc = divmod(n.key, 12)
    name = 'c df d ef e f fs g af a bf b'.split()[pc]
    if pc == 6 and n.bar in (13, 24):
        name = 'gf'
    if pc == 1 and n.bar == 24 and n.pos == 160:
        name = 'cs'
    return name + "'" * (octave - 4) + ',' * (4 - octave)


def dynamics(level):
    return ('pp', 'p', 'mp', 'mf', 'f', 'ff')[sum(level >= i for i in (49, 60, 72, 84, 97))]


def directions(line):
    """Mark changes of bow, solo cues and the dynamic terraces of a phrase."""
    marks = defaultdict(str)
    first = {}
    for chord in line.values():
        first.setdefault(chord[0].bar, chord[0])
    swells = {}
    if first:
        for start, end in HAIRPINS.get(next(iter(first.values())).part, []):
            if start in first and end in first:
                swells[first[start].tick] = first[end]
    end_swell = -1
    previous = None
    pizz = divisi = False
    last_mark, last_level = -BAR, 0
    for t, chord in sorted(line.items()):
        n = max(chord, key=lambda x: x.level)
        entry = previous is None or n.bar != previous.bar
        desks = DESKS.get(n.part, {}).get(n.bar)
        if entry and desks:
            marks[t] += fr'^\markup \small \italic "{desks}"'
            pizz = n.style == 'pizz'
        elif (n.style == 'pizz') != pizz:
            pizz = not pizz
            marks[t] += r'^\pizz' if pizz else r'^\arco'
        if n.part in STRINGS and (len(chord) > 1) != divisi:
            divisi = not divisi
            marks[t] += r'^\divisi' if divisi else r'^\unison'
        if n.style == 'short':
            marks[t] += r"-\tag #'print -."
        if entry:
            cue = CUES.get((n.part, n.bar))
            if cue:
                marks[t] += fr'^\markup \small \italic "{cue}"'
        restart = previous is None or t - previous.tick - previous.length >= BAR
        change = t - last_mark >= BAR and n.pos % BEAT == 0 and abs(n.level - last_level) >= 12
        section = (n.bar in TEMPI or n.bar == LAST) and n.pos == 0
        mark = restart or (change or section or t in swells) and dynamics(n.level) != dynamics(last_level)
        if t == end_swell or (t > end_swell and mark):
            marks[t] += '\\' + dynamics(n.level)
            last_mark, last_level = t, n.level
        if t in swells:
            marks[t] += r'\<' if swells[t].level > n.level else r'\>'
            end_swell = swells[t].tick
        previous = n

    # Group running notes by beat. Slur the shorter notes within a single breath.
    group = []
    for chord in [*line.values(), None]:
        n = chord[0] if chord else None
        if group and (not n or n.style != 'arco' or n.key == group[-1].key
                      or n.tick != group[-1].tick + group[-1].length
                      or n.tick >= group[0].tick + (BEAT if group[0].length <= 12 else BEAT * 2)
                      or (n.bar in (15, 16) and n.pos == 132)
                      or n.lead != group[0].lead or n.bar != group[0].bar):
            if len(group) >= 3 or (len(group) == 2 and group[0].lead):
                marks[group[0].tick] += '('
                marks[group[-1].tick] += ')'
            group = []
        if n and n.style == 'arco' and n.part in (*STRINGS, 'ob', 'cl', 'fl', 'bn', 'tpt'):
            group.append(n)
    return marks


DURATIONS = {192: '1', 168: '2..', 144: '2.', 96: '2', 72: '4.', 48: '4', 36: '8.', 24: '8',
             18: '16.', 12: '16', 6: '32', 3: '64'}


def durations(start, stop, rest):
    """Split at strong beats. A section of triplets uses written, expanded time."""
    while start < stop:
        for size, name in DURATIONS.items():
            if start + size > stop:
                continue
            if size > BEAT and (start % BEAT or (rest and size == 168)):
                continue
            if size == BEAT and start % BEAT and (rest or start % 24 or start < 96 < start + size):
                continue
            if size < BEAT and (start % BEAT) + size > BEAT:
                continue
            if size <= 24 and start % 24 + size > 24:
                continue
            yield name
            start += size
            break
        else:
            raise ValueError(f'Unspellable note or rest: {start}–{stop}')


def measure(bar, spans, marks):
    if not spans:
        return 'R1'
    # The tuplets in the piano are sixteenths, eighths, or two groups of
    # three quarters in bar 24. Surround only the groups played by this desk.
    base = BAR * (bar - 1)
    boundaries = {0, BAR}
    chords = {}
    for chord in spans:
        n = chord[0]
        start = max(0, n.tick - base)
        stop = min(BAR, n.tick - base + n.length)
        boundaries.update((start, stop))
        chords[start] = chord
    unit = 2 * BEAT if bar == 24 else BEAT
    tuplets = {p // unit * unit for p in boundaries if p % 6}
    for t in tuplets:
        boundaries.update((t, t + unit))
    words = []
    active = None
    for a, b in pairwise(sorted(boundaries)):
        if a in chords:
            active = chords[a]
        if active and active[0].tick + active[0].length <= base + a:
            active = None
        if a in tuplets:
            words.append(r'\tuplet 6/4 {' if bar in (1, 7, 182, 191) else r'\tuplet 3/2 {')
        if a // unit * unit in tuplets:
            names = list(durations((a % unit) * 3 // 2, (a % unit + b - a) * 3 // 2, not active))
        else:
            names = list(durations(a, b, not active))
        token = 'r'
        suffix = ''
        if active:
            keys = ' '.join(pitch(n) for n in active)
            token = keys if len(active) == 1 else f'<{keys}>'
            suffix = marks[base + a]
        for idx, length in enumerate(names):
            tie = active and (idx < len(names) - 1 or active[0].tick + active[0].length > base + b)
            words.append(token + length + (suffix if not idx else '') + ('~' if tie else ''))
        if b - unit in tuplets:
            words.append('}')
    return ' '.join(words)


def staff(part, label, clef, line):
    setup = [fr'  \new Staff = "{part}" \with {{']
    if label:
        setup.extend(fr'    {key} = \markup \small "{label}"'
                     for key in ('instrumentName', 'shortInstrumentName'))
    if clef == 'percussion':
        setup.extend([r'    \override StaffSymbol.line-count = #1',
                      r'    \override NoteHead.staff-position = #0'])
    setup.append('  } <<')
    if part == 'fl':
        setup.append(r'    \clock')
    setup.append(fr'    {{ \clef "{clef}"')
    by_bar = defaultdict(list)
    for chord in line.values():
        n = chord[0]
        for b in range(n.bar, (n.tick + n.length - 1) // BAR + 2):
            by_bar[b].append(chord)
    marks = directions(line)
    for b in range(1, LAST + 1):
        if b in CLEFS.get(part, {}):
            setup.append(fr'      \clef "{CLEFS[part][b]}"')
        if b in (1, 152, 160) and clef != 'percussion':
            setup.append(r'      \key af \major' if b == 152 else r'      \key c \minor')
        setup.append(f'      {measure(b, by_bar[b], marks)} |  % {b}')
    return '\n'.join([*setup, '    }', '  >>'])


def source(notes, tempos):
    lines = defaultdict(lambda: defaultdict(list))
    # Complete the harp's running groups on one staff when the phrase just
    # brushes middle C. Split the larger sweeps across both staves.
    harp = defaultdict(list)
    for n in notes:
        if n.part == 'hp':
            harp[n.tick // BEAT].append(n.key)
    for n in sorted(notes, key=lambda n: (n.tick, n.key)):
        part = n.part
        if n.part == 'hp':
            keys = harp[n.tick // BEAT]
            if max(keys) <= 62 and min(keys) < 60:
                part = 'hpBass'
            elif min(keys) < 55 and n.key < 60:
                part = 'hpBass'
        lines[part][n.tick].append(n)
    result = [HEADER, conductor(tempos), r'''
pizz = \markup \small \italic "pizz."
arco = \markup \small \italic "arco"
divisi = \markup \small \italic "div."
unison = \markup \small \italic "unis."
ensemble = <<''']
    for group in GROUPS:
        if group[0][0] == 'hp':
            result.append(r'\new PianoStaff \with { instrumentName = "Harp" shortInstrumentName = "Harp" } <<')
        else:
            result.append(r'\new StaffGroup <<')
        for part, label, clef in group:
            if part in lines or part in ('hp', 'hpBass', 'fl'):
                result.append(staff(part, label, clef, lines[part]))
        result.append('>>')
    return '\n'.join([*result, '>>', FOOT])


def proof(notes, midi, tempos):
    """Compare *written* durations, before playback gates or patch routing."""
    expected = Counter((n.part, n.tick, n.key, n.length) for n in notes)
    actual = Counter()
    clock = []
    for track in midi.tracks:
        part = track.name.removesuffix(':').removesuffix('Bass')
        tick = 0
        for message in track:
            tick += message.time
            if message.type == 'set_tempo':
                clock.append((tick * BEAT / midi.ticks_per_beat, message.tempo))
        if tick * BEAT != LAST * BAR * midi.ticks_per_beat:
            raise ValueError(f'Incomplete track in conductor’s score: {part}')
        single = mido.MidiFile(ticks_per_beat=midi.ticks_per_beat, tracks=[track])
        actual.update((part, t, k, d) for _, t, k, d, _ in events(single))
    if expected != actual:
        raise ValueError(f'Score MIDI disagrees: missing {(expected-actual).most_common(3)}, '
                         f'extra {(actual-expected).most_common(3)}')
    if sorted(clock) != tempos:
        raise ValueError(f'Score tempo map differs: {sorted(set(clock) ^ set(tempos))[:6]}')
    print(f'Conductor’s score matched {len(notes)} written notes and {len(clock)} tempo events')


def write(notes, folder, tempos):
    ly = folder / 'score.ly'
    ly.write_text(source(notes, tempos))
    run([tool('lilypond'), '-dno-point-and-click', '-o', ly.with_suffix(''), ly.resolve()],
        folder / 'score.lilypond.log')
    proof(notes, mido.MidiFile(ly.with_suffix('.midi')), tempos)
    return {bar: page for page, (a, b) in enumerate(pairwise((*PAGES, LAST + 1)), 1) for bar in range(a, b)}
