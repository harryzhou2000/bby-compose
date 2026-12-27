"""One clock and one set of parts for the conductor's score and the players."""
from dataclasses import dataclass
from importlib import import_module
from importlib.util import module_from_spec, spec_from_file_location
from itertools import groupby

import mido

from bby_compose.cli import events
from bby_compose.production import ROOT

PIANO = ROOT / 'compose/bby_a1_signal'
REDUCTION = ROOT / 'compose/bby_a1_signal_orchestra/reduction.ly'
BEAT, BAR = 48, 192
SECTIONS = {
    'opening': (1, 49), 'tenor': (50, 111), 'onde': (112, 143),
    'development': (144, 191), 'ritorno': (192, 241),
}
STRINGS = ('v1', 'v2', 'va', 'vc', 'cb')
RANGES = {
    'fl': (60, 96), 'ob': (58, 88), 'cl': (50, 91), 'bn': (34, 74),
    'h1': (41, 77), 'h2': (41, 77), 'tpt': (54, 84), 'solo': (54, 84), 'tbn': (40, 72),
    'tim': (36, 57), 'bd': (36, 36), 'cym': (60, 61), 'sn': (48, 48),
    'hp': (28, 96), 'sv': (55, 96), 'v1': (55, 96), 'v2': (55, 96), 'va': (48, 80),
    'vc': (36, 76), 'cb': (28, 55),
}


@dataclass(frozen=True)
class Strike:
    bar: int
    pos: int
    hand: int
    key: int
    length: float
    velocity: int
    top: bool
    lead: bool


@dataclass(frozen=True)
class Note:
    part: str
    bar: int
    pos: int
    key: int
    length: int
    level: int
    style: str
    lead: bool

    @property
    def tick(self):
        return (self.bar - 1) * BAR + self.pos


def read_piano(work):
    """Compile the checked piano source in isolation. No piano samples are used."""
    spec = spec_from_file_location('piano', PIANO / 'render.py')
    piano = module_from_spec(spec)
    spec.loader.exec_module(piano)
    work.mkdir(parents=True, exist_ok=True)
    piano.WORK = work
    midi = piano.prepare(reduction=REDUCTION)
    song = mido.MidiFile(work / 'tv.midi')
    notes = events(midi)
    top = {}
    for hand, t, key, length, _ in notes:
        top[hand, t] = max(top.get((hand, t), (0, 0)), (key, length))
    leads = piano.check_themes(midi, song, notes, top)
    closing, inner = piano.a1_return(midi, notes, song, top)
    # A1's outer voice follows its original rhythm except where the tenor
    # takes over, and for the final two phrases checked against the song.
    tv = piano.theme(song, 'song')
    outer = {(h, t) for h, t, k in closing if h == int(214 * BAR <= t < 226 * BAR)}
    outer.update((0, beat * BEAT) for _, beat, _ in piano.return_melody(tv))
    outer.difference_update((0, t) for _, t, _, d in piano.inner_marches(closing, tv)
                            if d is not None)
    leads.update(inner)
    leads.update((t, top[h, t][0]) for h, t in outer)
    if len(leads) != 56 + 109 + 111 + 109 + 69 + 104 or len(notes) != 4241:
        raise ValueError(f'Check the 241-bar source: {len(notes)} notes, {len(leads)} leads')
    strikes = []
    for hand, t, k, length, velocity in sorted(notes, key=lambda x: (x[1], x[0], x[2])):
        if not t.is_integer():
            raise ValueError(f'Off-grid piano attack: {t}')
        b, pos = divmod(int(t), BAR)
        strikes.append(Strike(b + 1, pos, hand, k, length, velocity,
                              top[hand, t][0] == k, (t, k) in leads))
    tempos = [(int(t), tempo) for t, tempo in piano.tempos(midi)]
    return strikes, tempos


# Restore the notated spans before choosing breath, bow and pluck lengths.
WRITTEN = {5.25: 6, 7: 8, 10.5: 12, 14: 16, 18: 24, 21: 24, 22.5: 24,
           28: 32, 31.5: 36, 42: 48, 63: 72, 66: 72, 117: 120, 126: 144, 138: 144}


class Section:
    def __init__(self, name, strikes):
        self.first, self.last = SECTIONS[name]
        self.notes = [n for n in strikes if self.first <= n.bar <= self.last]
        self.assigned = set()
        self.written = []

    def play(self, n, part, level, shift=0, style='arco', length=None):
        if shift % 12:
            raise ValueError(f'Transposition must be by octaves: {n}')
        self.assigned.add(n)
        if length is None:
            length = WRITTEN.get(n.length, int(n.length))
        self.add(part, n.bar, n.pos, n.key + shift, length, level, style, lead=n.lead)

    def add(self, part, bar, pos, key, length, level, style='arco', *, lead=False):
        n = Note(part, bar, pos, key, int(length), round(level), style, lead)
        low, high = RANGES[part]
        if not (self.first <= bar <= self.last and 0 <= pos < BAR and low <= key <= high
                and length == n.length > 0 and 1 <= n.level <= 127
                and (style in ('arco', 'short') or style == 'pizz' and part in STRINGS)):
            raise ValueError(f'Invalid part, range, duration or style: {n}')
        self.written.append(n)

    def finish(self):
        """A soloist has one line. Strings can divide at a shared rhythm."""
        missing = set(self.notes) - self.assigned
        if missing:
            raise ValueError(f'{len(missing)} unassigned attacks, including {next(iter(missing))}')
        notes = sorted(self.written, key=lambda n: (n.tick, n.part, n.key))
        stops = {}
        for (tick, part), chord in groupby(notes, key=lambda n: (n.tick, n.part)):
            voices = list(chord)
            if len(voices) > 1 and part not in (*STRINGS, 'hp'):
                raise ValueError(f'Multiple pitches for solo player: {voices}')
            if len({n.key for n in voices}) != len(voices):
                raise ValueError(f'Duplicate attack: {voices}')
            if len({(n.style, n.length) for n in voices}) > 1:
                raise ValueError(f'Conflicting articulations or rhythms: {voices}')
            stops_at = tick + voices[0].length
            if tick < stops.get(part, 0) or stops_at > self.last * BAR:
                raise ValueError(f'Overlap or spill into next section: {voices}')
            stops[part] = stops_at
        verify(self.notes, notes)
        return notes


def verify(strikes, notes):
    """Every piano attack must still sound in its original octave, even under a doubling."""
    actual = {(n.bar, n.pos, n.key) for n in notes}
    melody = {(n.bar, n.pos, n.key) for n in notes if n.lead}
    for n in strikes:
        if (n.bar, n.pos, n.key) not in (melody if n.lead else actual):
            raise ValueError(f'Lost piano attack: {n}')


def arrange(strikes, section=None):
    result = []
    for name in ([section] if section else SECTIONS):
        s = Section(name, strikes)
        import_module(name).arrange(s)
        notes = s.finish()
        print(f'{name}: {len(s.notes)} piano attacks → {len(notes)} orchestral notes')
        result.extend(notes)
    return result
