"""Explicitly scoped LMMS 1.2 piano import; no plugin or DSP emulation."""
from collections import defaultdict
from fractions import Fraction
from pathlib import Path
import hashlib
import json
import xml.etree.ElementTree as ET
import zlib
from .timing import tempo_changes

TICKS = 48  # LMMS ticks per quarter, not per bar.


def value(element, name, default):
    child = element.find(name)
    return float(child.get("value", default) if child is not None else element.get(name, default))


def extract(path: Path):
    raw = path.read_bytes()
    if path.suffix == ".mmpz":
        xml = zlib.decompress(raw[4:])
        if len(xml) != int.from_bytes(raw[:4], "big"):
            raise ValueError("LMMS compressed XML length mismatch")
    else:
        xml = raw
    root = ET.fromstring(xml)
    head = root.find("head")
    container = root.find("song/trackcontainer")
    if head is None or container is None:
        raise ValueError("Expected an LMMS song with a head and trackcontainer")
    master_pitch = int(value(head, "masterpitch", 0))
    tracks = []
    all_tracks = container.findall("track")
    if any(t.get("solo", "0") != "0" for t in all_tracks):
        raise ValueError("Solo routing is not supported by this importer")
    for track in all_tracks:
        if track.get("type") != "0" or track.get("muted", "0") != "0":
            continue
        instrument = track.find("instrumenttrack")
        if value(instrument, "pitch", 0) != 0 or value(instrument, "pan", 0) != 0:
            raise ValueError("Nonzero track pitch/pan requires a richer performance importer")
        base = int(value(instrument, "basenote", 57))
        shift = 57 - base + (master_pitch if value(instrument, "usemasterpitch", 1) else 0)
        midiport = instrument.find("midiport")
        base_velocity = int(value(midiport, "basevelocity", 63)) if midiport is not None else 63
        notes = []
        for pattern in track.findall("pattern"):
            if pattern.get("muted", "0") != "0":
                continue
            for note in pattern.findall("note"):
                length = int(note.get("len", "0"))
                if length <= 0 or len(note) or float(note.get("pan", "0")) != 0:
                    raise ValueError("Unsupported step note, detuning, or per-note pan")
                pitch = int(note.get("key")) + shift
                if not 0 <= pitch <= 127:
                    raise ValueError("Transposed pitch outside MIDI range")
                velocity = min(127, int(float(note.get("vol", "100")) * base_velocity / 100))
                if velocity == 0:
                    continue
                notes.append(dict(tick=int(pattern.get("pos", "0")) + int(note.get("pos", "0")),
                                  duration=length, pitch=pitch, velocity=velocity))
        if not notes:
            continue
        volume_child = instrument.find("vol")
        volume_id = volume_child.get("id") if volume_child is not None else None
        curves = []
        for at in all_tracks:
            if at.get("muted", "0") != "0":
                continue
            for ap in at.findall("automationpattern"):
                if ap.get("mute", "0") != "0":
                    continue
                if not volume_id or volume_id not in [o.get("id") for o in ap.findall("object")]:
                    continue
                mode = int(ap.get("prog", "0"))
                if mode not in (0, 1):
                    raise ValueError("Cubic volume automation is not supported")
                curves.append(dict(tick=int(ap.get("pos", "0")), duration=int(ap.get("len", "0")),
                                   mode="linear" if mode == 1 else "step",
                                   points=sorted([[int(p.get("pos")), float(p.get("value"))]
                                                  for p in ap.findall("time")])) )
        tracks.append(dict(name=track.get("name"), channel=len(tracks),
                           initial_volume=value(instrument, "vol", 100),
                           pitch_shift=shift, base_velocity=base_velocity,
                           notes=sorted(notes, key=lambda n: (n["tick"], n["pitch"], n["duration"])),
                           volume=sorted(curves, key=lambda c: c["tick"])))
    bpm_child = head.find("bpm")
    bpm_id = bpm_child.get("id") if bpm_child is not None else None
    tempo = []
    for at in all_tracks:
        if at.get("muted", "0") != "0":
            continue
        for ap in at.findall("automationpattern"):
            if ap.get("mute", "0") != "0" or not ap.findall("time"):
                continue
            if bpm_id and bpm_id in [o.get("id") for o in ap.findall("object")]:
                mode = int(ap.get("prog", "0"))
                if mode not in (0, 1):
                    raise ValueError("Cubic tempo automation is not supported")
                tempo.append(dict(tick=int(ap.get("pos", "0")), duration=int(ap.get("len", "0")),
                                  mode="linear" if mode else "step",
                                  points=sorted([[int(p.get("pos")), float(p.get("value"))]
                                                 for p in ap.findall("time")])))
    if not tracks or len(tracks) > 9:
        raise ValueError("Expected one to nine active melodic tracks")
    data = dict(source=str(path), source_sha256=hashlib.sha256(raw).hexdigest(),
                lmms_version=root.get("creatorversion"), ticks_per_beat=TICKS,
                bpm=value(head, "bpm", 140), master_volume=value(head, "mastervol", 100),
                time_signature=[int(value(head, "timesig_numerator", 4)),
                                int(value(head, "timesig_denominator", 4))],
                tracks=tracks,
                limitations=["NeoPiano VST, effects and plugin state are not reproduced.",
                             "LMMS volume automation is applied as linear gain to rendered stems.",
                             "Enharmonic spellings are generated; LMMS stores chromatic keys."])
    if tempo:
        data["tempo"] = sorted(tempo, key=lambda c: c["tick"])
    return data


def lily_pitch(pitch):
    # LilyPond c' = MIDI 60. Flat spellings suit this piece but imply no key signature.
    name = ("c", "des", "d", "ees", "e", "f", "ges", "g", "aes", "a", "bes", "b")[pitch % 12]
    octave = pitch // 12 - 4
    return name + ("'" * octave if octave >= 0 else "," * -octave)


def duration(ticks):
    f = Fraction(ticks, TICKS * 4)
    return f"1*{f.numerator}/{f.denominator}"


def lily_source(data):
    """Greedy interval partition preserves overlaps without quantizing any event."""
    lines = ['\\version "2.26.0"', '\\language "nederlands"',
             '% Imported from an LMMS project. See README.md for canonical source selection.',
             '% Note velocities and track gain curves live in the sibling performance JSON.',
             '% MIDI only; PDF layout can be added later.',
             '\\header { title = "BBY" }']
    staves = []
    if data.get("tempo"):
        tempo_lines = []
        previous = 0
        for tick, bpm in tempo_changes(data):
            if tick > previous:
                tempo_lines.append("s" + duration(tick-previous))
            tempo_lines.append(f"\\tempo 4 = {bpm}")
            previous = tick
        lines.append("tempoMap = {\n  " + "\n  ".join(tempo_lines) + "\n}")
    next_channel = 0
    for index, track in enumerate(data["tracks"]):
        groups = defaultdict(list)
        for note in track["notes"]:
            groups[(note["tick"], note["duration"])].append(note["pitch"])
        lanes = []
        ends = []
        group_lanes = {}
        for (tick, length), pitches in sorted(groups.items()):
            lane = next((i for i, end in enumerate(ends) if end <= tick), len(lanes))
            if lane == len(lanes):
                lanes.append([])
                ends.append(0)
            group_lanes[(tick, length)] = lane
            if tick > ends[lane]:
                lanes[lane].append("s" + duration(tick - ends[lane]))
            pitch_text = lily_pitch(pitches[0]) if len(pitches) == 1 else "<" + " ".join(map(lily_pitch, pitches)) + ">"
            lanes[lane].append(f"{pitch_text}{duration(length)} % LMMS tick {tick}")
            ends[lane] = tick + length
        lane_staves = []
        track["midi_channels"] = list(range(next_channel, next_channel + len(lanes)))
        if next_channel + len(lanes) > 9:
            raise ValueError("Too many independent voices for the supported melodic MIDI channels")
        for note in track["notes"]:
            note["channel"] = next_channel + group_lanes[(note["tick"], note["duration"])]
        for j, lane in enumerate(lanes):
            ident = f"staff{chr(65 + index)}voice{chr(65 + j)}"
            lines.append(ident + " = \\absolute {\n  " + "\n  ".join(lane) + "\n}")
            num, den = data["time_signature"]
            tempo_setting = "" if data.get("tempo") else f'\\tempo 4 = {int(data["bpm"])} '
            music = f'{{ \\time {num}/{den} {tempo_setting}\\{ident} }}'
            if data.get("tempo") and index == 0 and j == 0:
                music = f'<< {music} {{ \\tempoMap }} >>'
            lane_staves.append(f'\\new Staff = "staff{index}_{j}" \\with {{ midiInstrument = "acoustic grand" }} ' + music)
        next_channel += len(lanes)
        name = json.dumps(track["name"], ensure_ascii=False)
        staves.append(f'\\new StaffGroup \\with {{ instrumentName = {name} }} << ' + " ".join(lane_staves) + " >>")
    lines.append('\\score {\n  <<\n    ' + "\n    ".join(staves) +
                 "\n  >>\n  \\midi { \\context { \\Score midiChannelMapping = #'staff } }\n}")
    return "\n\n".join(lines) + "\n"
