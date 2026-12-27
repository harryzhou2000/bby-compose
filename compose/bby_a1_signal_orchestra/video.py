"""Chaptered listening film. The piano reduction and the players use the same clock."""
import argparse
from bisect import bisect_right
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace

import mido
import pymupdf
import soundfile as sf
from PIL import Image, ImageDraw

from bby_compose.production import ROOT, sha256
from bby_compose.score_sync import Performance
from render import OUTPUT
from score import BEAT, REDUCTION, Note

sys.path.insert(0, str(ROOT / 'scripts'))
import build_score_video as video
import check_score_video as check

# The short cues refer to musical events rather than changes of camera angle.
CUES = {
    1: 'Solo violin, six notes in one bow',
    4: 'Five short strokes in the cellos',
    5: 'Harp joins the solo violin',
    9: 'The trumpets lead the brass',
    15: 'Trumpets over snare and timpani',
    18: 'Violas and horn enter over the snare',
    20: 'Trombone answers the held notes',
    24: 'The brass climb in triplets',
    26: 'Listen for the turn under the woodwinds',
    28: 'The strings take up the repeated Cs',
    32: 'Horn and oboe lead into the high strings',
    37: 'Flute answers the oboe',
    40: 'Four quick replies and a sudden break',
    42: 'The low march returns',
    45: 'The flute climbs into the call',
    46: 'The solo trumpet comes forward',
    47: 'The orchestra returns on beat two',
    50: 'A falling bass under the woodwinds',
    58: 'Listen for the lower register',
    62: 'The cellos take the melody',
    72: 'Five repeated notes over a held bass',
    77: 'The tune rises out of the middle strings',
    86: 'The answering chords come in late',
    94: 'Three long notes over a rolling bass',
    98: 'The clarinet opens a quieter song',
    105: 'Follow the low strings into the next wave',
    112: 'The tune changes hands and octaves',
    122: 'Four Cs and a dotted turn',
    127: 'A high call and a lower reply',
    133: 'Five strokes under a falling arpeggio',
    136: 'The fanfare slips into the running notes',
    140: 'Two violin lines open out',
    144: 'A rising sixth over the bass',
    148: 'Five quiet strokes begin the exchange',
    152: 'Groups of three, three and two',
    160: 'Five strokes pass between registers',
    168: 'The rising sixth expands into chords',
    176: 'Listen for the bassoon under the flute',
    182: 'The solo violin recalls the opening',
    184: 'The rising sixth comes closer together',
    192: 'Low strings and a solo violin reply',
    198: 'A rising sixth inside the held notes',
    205: 'Five Cs tucked into the cellos',
    209: 'The same pulse an octave higher',
    215: 'Clarinet calls and violas answer',
    221: 'The two lines climb together',
    227: 'A horn carries the inner voice',
    231: 'The tune comes back to the surface',
    235: 'A last rising sixth inside the cadence',
    239: 'Let the chord fade',
    241: 'Five closing strokes on C',
}
# Desk order follows the conductor's score. Illuminate the written durations
# with a short visual release so fast figures read as one gesture.
LABELS = {
    'fl': 'Fl', 'ob': 'Ob', 'cl': 'Cl', 'bn': 'Bn',
    'h1': 'Hn I', 'h2': 'Hn II', 'tpt': 'Tpts', 'solo': 'Tpt', 'tbn': 'Tbn',
    'tim': 'Timp', 'sn': 'Sn', 'bd': 'BD', 'cym': 'Cym', 'hp': 'Harp', 'sv': 'Vln',
    'v1': 'Vln I', 'v2': 'Vln II', 'va': 'Vla', 'vc': 'Vc', 'cb': 'Cb',
}


class ListeningFilm(video.Film):
    def __init__(self, clock, rows, length, notes, pages):
        super().__init__(clock, rows, length, video.SECTIONS, 'Signal and Answer',
                         'ORCHESTRA     /     Piano reduction')
        self.pages = pages
        self.cues = list(CUES)
        self.cue = video.font('Lato', 30)
        self.label = video.font('Lato:style=Bold', 21)
        self.desks = {}
        for part, label in LABELS.items():
            line = [n for n in notes if n.part == part]
            if line:
                tiles = []
                for step in range(9):
                    tile = Image.new('RGB', (61, 42), video.PAPER)
                    draw = ImageDraw.Draw(tile)
                    color = tuple(round(a + (b - a) * step / 8)
                                  for a, b in zip((252, 250, 244), (0, 102, 102)))
                    draw.rounded_rectangle((0, 0, 60, 41), 6, color)
                    draw.text((30, 20), label, video.PAPER if step >= 5 else video.INK,
                              self.label, anchor='mm')
                    tiles.append(tile)
                self.desks[label] = ([n.tick for n in line],
                                     [clock.seconds((n.tick+n.length)/BEAT) for n in line], tiles)

    def page(self, index, section, bar, bpm, second):
        frame = super().page(index, section, bar, bpm, second)
        draw = ImageDraw.Draw(frame)
        cue = CUES[self.cues[bisect_right(self.cues, bar)-1]]
        draw.text((945, 52), f'FULL SCORE    /    p. {self.pages[str(bar)]}',
                  video.TEAL, self.label, anchor='mm')
        draw.text((945, 96), cue, video.INK, self.cue, anchor='mm')
        return frame

    def frame(self, t):
        image = super().frame(t)
        draw = ImageDraw.Draw(image)
        draw.rectangle((330, 991, 1612, 1079), video.PAPER)
        beat, _ = self.clock.at(t)
        spacing = 1260 / len(self.desks)
        for i, (ticks, ends, tiles) in enumerate(self.desks.values()):
            j = bisect_right(ticks, beat * BEAT + 1e-4) - 1
            strength = max(0, min(1, 1 - (t - ends[j]) / .26)) if j >= 0 else 0
            x = round(970 + (i - (len(self.desks) - 1) / 2) * spacing)
            image.paste(tiles[round(8*strength)], (x-30, 1001))
        draw.line((340, 1060, 1600, 1060), video.RULE, 4)
        draw.line((340, 1060, 340 + round(1260*t/self.length), 1060), video.TEAL, 4)
        for boundary in self.times[1:]:
            x = 340 + round(1260*boundary/self.length)
            draw.line((x, 1057, x, 1064), video.PAPER, 4)
        return image


def check_build(folder, pages):
    """Reject a stale recording after a score-only build or a change of pagination."""
    report = json.loads((folder / 'audio/render.json').read_text())
    for key, name in [('score', 'players.midi'), ('mapping', 'players.orchestra.json'),
                      ('performance', 'audio/performance.midi'), ('wav', 'audio/mix.wav')]:
        if sha256(folder / name) != report[f'{key}_sha256']:
            raise ValueError(f'{name} does not match this take. Rebuild the orchestra first.')
    with pymupdf.open(folder / 'score.pdf') as pdf:
        for i, page in enumerate(pdf, 1):
            bars = {bar for bar, p in pages.items() if p == i}
            labels = {span['text'].strip() for block in page.get_text('dict')['blocks']
                      for line in block.get('lines', []) for span in line['spans']}
            if not bars or bars - labels:
                raise ValueError(f'Check conductor score page {i} for bars {bars - labels}')
        if len(pdf) != max(pages.values()) or len(pages) != 241:
            raise ValueError('Check conductor score pagination')
    performance = Performance(mido.MidiFile(folder / 'audio/performance.midi'))
    performance.check_score(Performance(mido.MidiFile(folder / 'score.midi')))
    return performance


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--folder', type=Path, default=OUTPUT)
    parser.add_argument('--still', type=float, help='preview one frame, seconds from the start')
    parser.add_argument('--check-only', action='store_true')
    args = parser.parse_args()
    folder = args.folder.resolve()
    check.MIDI = folder / 'piano/signal-performance.midi'
    check.AUDIO = folder / 'audio/mix.wav'
    notes = [Note(**n) for n in json.loads((folder / 'notes.json').read_text())]
    pages = json.loads((folder / 'pages.json').read_text())
    audio = check_build(folder, pages)
    length = sf.info(check.AUDIO).duration
    target = folder / 'signal-and-answer.mp4'
    with TemporaryDirectory(dir=folder) as tmp:
        clock, rows = video.engrave(REDUCTION, check.MIDI, Path(tmp))
        if (audio.end != clock.end or audio.tempos != clock.tempos or
                audio.starts != [s * audio.ppq // clock.ppq for s in clock.starts]):
            raise ValueError('Piano and orchestra clocks disagree')
        film = ListeningFilm(clock, rows, length, notes, pages)
        if args.still is not None:
            film.frame(args.still).save(folder / 'preview.png')
            return
        movie = target
        if not args.check_only:
            settings = SimpleNamespace(audio=check.AUDIO, fps=30, height=1080,
                                       title='Signal and Answer  ·  Orchestra')
            movie = video.encode(film, settings, 0, length, Path(tmp))
        fps = check.check_container(movie, clock, length)
        check.check_audio(movie)
        check.check_cursor(movie, rows, fps)
        if not args.check_only:
            movie.replace(target)
    print(target)


if __name__ == '__main__':
    main()
