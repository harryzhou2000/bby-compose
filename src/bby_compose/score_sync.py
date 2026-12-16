"""Match a linear LilyPond piano score to its performance MIDI."""

from bisect import bisect_left, bisect_right
from collections import Counter, defaultdict
from dataclasses import dataclass
from fractions import Fraction
from statistics import median

import mido


class Performance:
    """Keep the MIDI clock in integer tick × microsecond units until lookup."""

    def __init__(self, midi):
        self.ppq = midi.ticks_per_beat
        self.attacks = Counter()
        self.ticks, self.starts, self.tempos = [0], [0], [500000]
        elapsed = tick = 0
        for message in mido.merge_tracks(midi.tracks):
            tick += message.time
            elapsed += message.time * self.tempos[-1]
            if message.type == "set_tempo":
                self.ticks.append(tick)
                self.starts.append(elapsed)
                self.tempos.append(message.tempo)
            elif message.type == "note_on" and message.velocity:
                self.attacks[Fraction(tick, self.ppq), message.note] += 1
            elif message.type == "time_signature" and (message.numerator, message.denominator) != (4, 4):
                raise ValueError("The score video currently expects 4/4 throughout")
        self.end = Fraction(tick, self.ppq)
        if not self.attacks or self.end % 4:
            raise ValueError("Expected complete 4/4 bars and a nonempty MIDI performance")
        self.onsets = sorted({self.seconds(q) for q, _ in self.attacks})

    def frame_time(self, t, fps):
        """Place the cursor exactly on the chord during its first audible frame."""
        # Avoid moving an attack on a frame boundary into the preceding frame.
        i = bisect_left(self.onsets, t - 1e-8)
        if i < len(self.onsets) and self.onsets[i] < t + 1/fps - 1e-8:
            return self.onsets[i]
        return t + .5/fps

    def seconds(self, beat):
        tick = beat * self.ppq
        i = bisect_right(self.ticks, tick) - 1
        return float(self.starts[i] + self.tempos[i] * (tick - self.ticks[i])) / (self.ppq * 1e6)

    def at(self, seconds):
        elapsed = round(max(0, seconds) * self.ppq * 1e6)
        i = bisect_right(self.starts, elapsed) - 1
        tick = self.ticks[i] + (elapsed - self.starts[i]) / self.tempos[i]
        return min(tick / self.ppq, float(self.end)), round(60_000_000 / self.tempos[i])

    def check_score(self, engraved):
        # Touch and pedal may change. Compare every chord member including repeats.
        if self.end != engraved.end or self.attacks != engraved.attacks:
            raise ValueError("Performance notes or length differ from the score. Rebuild the piano.")


@dataclass
class System:
    page: int
    start: int
    stop: int
    top: float
    bottom: float
    bars: list
    beats: list
    positions: list

    def cursor(self, beat):
        """Interpolate between note centres, landing on the final barline."""
        i = bisect_right(self.beats, beat)
        if not i:
            return self.positions[0]
        if i == len(self.beats):
            return self.positions[-1]
        p = (beat - self.beats[i-1]) / (self.beats[i] - self.beats[i-1])
        return self.positions[i-1] * (1-p) + self.positions[i] * p


def systems(pages, performance):
    """Read the time marks from scripts/score_cursor.ily in PDF points."""
    notes, rests, staffs = defaultdict(list), defaultdict(list), defaultdict(list)
    heights = defaultdict(list)
    bars = {}
    prefix = "https://score.invalid/"
    for page in pages:
        for link in page.get_links():
            uri = link.get("uri", "")
            if not uri.startswith(prefix):
                continue
            kind, time = uri[len(prefix):].split("/", 1)
            beat = Fraction(time)
            x0, y0, x1, y1 = link["from"]
            if kind == "staff":
                staffs[beat].append((page.number, x0, y0, y1))
            elif kind == "bar":
                bars[beat] = (x0 + x1) / 2
            else:
                (notes if kind == "note" else rests)[beat].append((x0 + x1) / 2)
                heights[beat].extend([y0, y1])

    missing = {t for t, _ in performance.attacks} - notes.keys()
    if missing:
        raise ValueError(f"No printed note at quarter {min(missing)}. Check the layout and MIDI.")
    if not staffs or min(staffs) != 0 or max(staffs) >= performance.end:
        raise ValueError("Expected a single continuous score starting at zero")
    starts = sorted(staffs) + [performance.end]
    # A simultaneous rest may be horizontally displaced. Prefer the actual chord.
    points = sorted((t, median(xs)) for t, xs in (rests | notes).items())
    times = [t for t, _ in points]
    result = []
    for start, stop in zip(starts, starts[1:]):
        rows = staffs[start]
        if len(rows) != 2 or rows[0][0] != rows[1][0] or start % 4 or stop % 4:
            raise ValueError(f"Expected two staves and complete bars at quarter {start}")
        page, left, top, _ = min(rows, key=lambda row: row[2])
        bottom = max(row[3] for row in rows)
        # A barline belongs to the end of the old bar. Its following note can
        # sit much further right, especially after a clef or key change.
        try:
            edges = [left] + [bars[t] for t in range(int(start)+4, int(stop)+1, 4)]
        except KeyError as e:
            raise ValueError(f"Missing barline at quarter {e.args[0]}") from e
        line = points[bisect_left(times, start):bisect_left(times, stop)]
        line.append((stop, edges[-1]))
        if line[0][0] != start or any(b[1] <= a[1] for a, b in zip(line, line[1:])):
            raise ValueError(f"Ambiguous horizontal positions near bar {start // 4 + 1}")
        # Include ledger notes beyond either staff, e.g. the final three octaves.
        ys = [y for t, _ in line[:-1] for y in heights[t]]
        result.append(System(page, int(start), int(stop), min(top, *ys), max(bottom, *ys), edges,
                             [float(t) for t, _ in line], [x for _, x in line]))
    return result
