"""LMMS tick-resolution automation and MIDI tempo timing."""
import numpy as np

TICKS = 48


def curve_values(initial, curves, count):
    values = np.full(count, initial, dtype=float)
    for curve in sorted(curves, key=lambda c: c["tick"]):
        if not curve["points"]:
            continue
        start = curve["tick"]
        end = min(count, start + curve["duration"])
        if start >= count or end <= start:
            continue
        x, y = np.array(curve["points"]).T
        local = np.arange(end-start)
        if curve["mode"] == "linear":
            segment = np.interp(local, x, y, left=0)
        else:
            indices = np.searchsorted(x, local, side="right")-1
            segment = np.where(indices < 0, 0, y[np.maximum(0, indices)])
        values[start:end] = segment
        values[end:] = segment[-1]
    return values


def tempo_changes(data):
    if not data.get("tempo"):
        return [(0, int(data["bpm"]))]
    end = max(n["tick"]+n["duration"] for t in data["tracks"] for n in t["notes"])
    # LMMS 1.2.2's IntModel::value() casts to int (truncates positive BPM).
    bpm = curve_values(data["bpm"], data["tempo"], end+1).astype(int)
    if np.any(bpm <= 0):
        raise ValueError("Tempo must be positive")
    changes = np.concatenate(([0], np.flatnonzero(np.diff(bpm))+1))
    return [(int(t), int(bpm[t])) for t in changes]


def tempo_clock(data):
    changes = tempo_changes(data)
    ticks = np.array([t for t, _ in changes], dtype=float)
    # Match the integer microsecond precision written by LilyPond/MIDI.
    seconds_per_tick = np.array([int(60_000_000/bpm)/1_000_000/TICKS for _, bpm in changes])
    seconds = np.concatenate(([0.], np.cumsum(np.diff(ticks)*seconds_per_tick[:-1])))
    return ticks, seconds, seconds_per_tick
