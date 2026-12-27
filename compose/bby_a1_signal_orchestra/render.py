"""Build the concert score and perform it with the repository's sfizz orchestra."""
import argparse
from collections import defaultdict
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

import mido

from bby_compose.cli import save_json
from bby_compose.orchestra import ROOT, render
from score import BAR, BEAT, SECTIONS, STRINGS, arrange, read_piano

OUTPUT = ROOT / 'build/bby_a1_signal_orchestra'

# Instrument name, VPO base patch, stage position, balance in dB.
PLAYERS = {
    'fl': ('Flute', 'Woodwinds/flute-SOLO', -.22, -3.5),
    'ob': ('Oboe', 'Woodwinds/oboe-SOLO', .10, -3),
    'cl': ('Clarinet', 'Woodwinds/clarinet-SOLO', -.08, -4),
    'bn': ('Bassoon', 'Woodwinds/bassoon-SOLO', .24, -5.5),
    'h1': ('Horn I', 'Brass/french-horn-SOLO', -.40, -3),
    'h2': ('Horn II', 'Brass/french-horn-SOLO', -.30, -4),
    'tpt': ('Trumpets', 'Brass/trumpet-SEC', .18, -1),
    'solo': ('Solo trumpet', 'Brass/trumpet-SOLO', .12, -2.5),
    'tbn': ('Trombone', 'Brass/trombone-SOLO', .34, 1),
    'tim': ('Timpani', 'Percussion/timpani-hit.sfz', -.14, -6),
    'bd': ('Bass drum', 'Percussion/bassdrum.sfz', .1, -10),
    'cym': ('Cymbals', 'Percussion/cymbals.sfz', -.34, -9),
    'sn': ('Snare', 'Percussion/snare.sfz', .32, -4),
    'hp': ('Harp', 'Strings/harp-dampened.sfz', -.48, -8),
    'sv': ('Solo violin', 'Strings/2nd-violin-SOLO', -.25, 4),
    'v1': ('Violins I', 'Strings/1st-violin-SEC', -.58, 0),
    'v2': ('Violins II', 'Strings/2nd-violin-SEC', -.32, 1),
    'va': ('Violas', 'Strings/viola-SEC', .08, -1),
    'vc': ('Cellos', 'Strings/cello-SEC', .36, -1),
    'cb': ('Basses', 'Strings/bass-SEC', .50, -4),
}


def add_track(midi, name, messages, end):
    track = midi.add_track(name)
    last = 0
    for t, msg in sorted(messages, key=lambda item: (item[0], item[1].type == 'note_on')):
        track.append(msg.copy(time=t - last))
        last = t
    track.append(mido.MetaMessage('end_of_track', time=end - last))


def expression(notes, start):
    """Bow or breath pressure. Keep one gesture through a short group of notes."""
    curve = {}
    for n in notes:
        t = n.tick - start
        target = min(121, max(48, n.level + 20))
        curve[t] = max(target, curve.get(t, 0))
        if n.length >= 48:
            # Let the attack bloom, then yield to the moving voices. At the
            # last fermata make space for the five strokes that follow.
            held = n.length >= 96
            curve[t + (24 if held else 16)] = target + (4 if n.lead else 2)
            release = 12 if held else 4
            if n.bar in (239, 240):
                release = 40
                curve[t + n.length * 2 // 3] = target - 20
            curve[t + n.length - 6] = target - release
    return [(t / BEAT, v) for t, v in sorted(curve.items())]


def performance(notes, tempos, first, last, folder):
    start = (first - 1) * BAR
    end = last * BAR - start
    midi = mido.MidiFile(type=1, ticks_per_beat=BEAT)
    clock = {max(0, tick - start): tempo for tick, tempo in tempos if tick < last * BAR}
    conductor = [(0, mido.MetaMessage('time_signature', numerator=4, denominator=4)),
                 (0, mido.MetaMessage('key_signature', key='Cm'))]
    conductor.extend((t, mido.MetaMessage('set_tempo', tempo=v)) for t, v in clock.items())
    add_track(midi, 'Signal and Answer', conductor, end)
    routes = defaultdict(list)
    for n in notes:
        patch = PLAYERS[n.part][1]
        style = '' if patch.endswith('.sfz') else n.style
        routes[n.part, style].append(n)
    parts = {}
    for (part, style), line in sorted(routes.items()):
        name, patch, pan, gain = PLAYERS[part]
        if style == 'arco':
            patch += '-PERF.sfz'
        elif style:
            name += ' ' + style
            patch += '-pizzicato.sfz' if style == 'pizz' else '-staccato.sfz'
            gain -= 5 if style == 'short' else 3
        parts[name] = dict(sfz=patch, pan=pan, gain_db=gain)
        if style == 'arco':
            parts[name]['cc1'] = expression(line, start)
        messages = []
        attacks = {(n.tick, n.key) for n in line}
        for n in line:
            t = n.tick - start
            velocity = n.level
            if style == 'arco':
                velocity = round(50 + .52 * n.level) + (10 if n.length <= 24 else 0)
            gate = .62 if n.style == 'short' else .93 if n.part not in STRINGS else .98
            if part == 'sv':
                # Keep the patch's fast attack light. Shape the phrase with CC1.
                velocity = 62 + n.level // 6
                gate = .93
            elif part == 'hp' and n.key >= 79:
                velocity -= min(12, n.key - 76)
            elif n.lead and n.length <= BEAT and (n.tick + n.length, n.key) in attacks:
                gate = .80
            release = t + max(1, round(n.length * gate))
            messages.append((t, mido.Message('note_on', note=n.key, velocity=min(125, velocity))))
            messages.append((release, mido.Message('note_off', note=n.key, velocity=0)))
        add_track(midi, name, messages, end)
    score = folder / 'players.midi'
    midi.save(score)
    save_json(score.with_suffix('.orchestra.json'), {'room': .35, 'parts': parts})
    return score


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--section', choices=SECTIONS, help='audition one section without engraving')
    parser.add_argument('--output', type=Path)
    parser.add_argument('--stems', action='store_true')
    parser.add_argument('--jobs', type=int, default=1, help='number of parallel sfizz players')
    parser.add_argument('--score-only', action='store_true')
    parser.add_argument('--no-print', action='store_true')
    args = parser.parse_args()
    first, last = SECTIONS.get(args.section, (1, 241))
    dest = args.output or (OUTPUT / 'previews' / args.section if args.section else OUTPUT)
    dest.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=dest) as tmp:
        work = Path(tmp)
        strikes, tempos = read_piano(work / 'piano')
        notes = arrange(strikes, args.section)
        save_json(work / 'notes.json', [asdict(n) for n in notes])
        score = performance(notes, tempos, first, last, work)
        if not args.section and not args.no_print:
            import engrave
            pages = engrave.write(notes, work, tempos)
            save_json(work / 'pages.json', pages)
        if not args.score_only:
            report = render(score, work / 'audio', stems=args.stems, mp3=True,
                            log_native=True, jobs=args.jobs)
            report.update(score=str(dest / score.name), mapping=str(dest / 'players.orchestra.json'))
            save_json(work / 'audio/render.json', report)
            print(f"{len(report['parts'])} patches, {report['duration_seconds']:.3f} s")
        for path in work.rglob('*'):
            if path.is_file():
                target = dest / path.relative_to(work)
                target.parent.mkdir(parents=True, exist_ok=True)
                path.replace(target)
    print(dest)


if __name__ == '__main__':
    main()
