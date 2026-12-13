"""Make a self-contained listening example from short local score and source clips."""

import base64
import json
from pathlib import Path
import subprocess
import tempfile

import numpy as np
import soundfile as sf


ROOT = Path(__file__).resolve().parents[1]
EAR = ROOT / "build/yamato-ear"
MUSIC = EAR / "melodies"
MEDIA = ROOT / "compose/space-battleship-yamato/media"
PIANO = "bby_a1-signal-and-answer.wav"
OLD = ROOT / "bkp/local/bby_a1_signal/onde-before-fgf" / PIANO


def data_url(mime, data):
    return "data:" + mime + ";base64," + base64.b64encode(data).decode("ascii")


def spectrum(x, rate, pitch, harmonics):
    """Three frequency windows in the same FFT. No note detector or pitch mask."""
    width, height = 680, 100
    size = round(.105 * rate)
    padded = np.pad(x, (size // 2, size))
    window = np.hanning(size)
    nfft = 16384
    center = 440 * 2 ** ((pitch - 69) / 12)
    # All three strips span the same intervals, from +4 down to -4 semitones.
    freqs = center * 2 ** (np.linspace(4, -4, height) / 12)
    hz = np.outer(harmonics, freqs).ravel()
    bins = np.fft.rfftfreq(nfft, 1 / rate)
    columns = []
    for offset in np.linspace(0, len(x), width, endpoint=False).astype(int):
        fft = np.abs(np.fft.rfft(padded[offset:offset+size] * window, nfft))
        columns.append(np.interp(hz, bins, fft))
    data = np.array(columns).T.reshape(len(harmonics), height, width)
    ref = np.quantile(data, .999, axis=(1, 2), keepdims=True)
    level = 20 * np.log10((data + 1e-9) / (ref + 1e-9))
    palette = np.array([[11, 31, 43], [15, 65, 79], [40, 136, 140],
                        [122, 204, 180], [255, 214, 107], [255, 251, 211]])
    colors = np.linspace(-33, 0, len(palette))
    pixels = np.stack([np.interp(level, colors, ch) for ch in palette.T], axis=-1)
    png = subprocess.run(
        ["ffmpeg", "-v", "error", "-f", "rawvideo", "-pix_fmt", "rgb24",
         "-s", f"{width}x{height * len(harmonics)}", "-i", "-", "-frames:v", "1",
         "-f", "image2pipe", "-c:v", "png", "-"],
        input=pixels.astype("uint8").tobytes(), capture_output=True, check=True)
    return data_url("image/png", png.stdout)


def clip(label, path, start, end, pitch, harmonics, right=False):
    with sf.SoundFile(path) as stream:
        rate = stream.samplerate
        stream.seek(round(rate * start))
        x = stream.read(round(rate * (end - start)), always_2d=True)
    if right:
        x = x[:, -1:]
    image = spectrum(x.mean(axis=1), rate, pitch, harmonics)
    x *= min(.84 / np.max(np.abs(x)), .115 / np.sqrt(np.mean(x*x)))
    ramp = np.linspace(0, 1, round(rate * .018))[:, None]
    x[:len(ramp)] *= ramp
    x[-len(ramp):] *= ramp[::-1]
    with tempfile.TemporaryDirectory() as folder:
        dest = Path(folder) / "clip.mp3"
        subprocess.run(
            ["ffmpeg", "-v", "error", "-f", "f32le", "-ar", str(rate), "-ac",
             str(x.shape[1]), "-i", "-", "-b:a", "192k", str(dest)],
            input=x.astype("<f4").tobytes(), check=True)
        sound = data_url("audio/mpeg", dest.read_bytes())
    return dict(label=label, image=image, audio=sound)


def main():
    examples = []

    def example(title, note, start, end, times, pitch, harmonics, tracks):
        clips = [clip(name, path, start, end, pitch, harmonics, right)
                 for name, path, right in tracks]
        examples.append(dict(title=title, note=note, start=start, end=end,
                             times=times, pitch=pitch, harmonics=harmonics, clips=clips))

    strings = [("Strings · right channel", EAR / "sources/b.wav", True),
               ("Melody score", MUSIC / "sorrow.wav", False)]
    example("Sorrow · 0:53",
            "Watch the bottom strip around 53.7 seconds. A brief A near 220 Hz fills the space "
            "between two Gs. Higher up, the G overtone near 980 Hz gives way to the A overtone "
            "near 1,100 Hz. Switch to the melody score to hear the line alone.",
            52.12, 54.96, [52.76, 53.515, 53.895, 54.39, 54.95], 55, [5, 2, 1], strings)
    example("Sorrow · 1:52",
            "The same turn returns beneath the high strings. Listen to how much time the bow "
            "gives the A before settling back onto G.",
            111.52, 114.41, [112.16, 112.89, 113.355, 113.76, 114.39], 55, [3, 2, 1], strings)
    example("Sunset · 0:58",
            "The A is much shorter here. A sustained accompaniment note blurs the bottom band. "
            "Look for the brief rise around 58.75 seconds in the two higher bands.",
            57.62, 59.62, [58.1, 58.66, 58.85, 59.22, 59.595], 67, [5, 4, 1],
            [("Orchestra", EAR / "sources/a.wav", False), ("Melody score", MUSIC / "sunset.wav", False)])
    example("TV · 0:38",
            "In C minor the turn reads F–G–F. The consonant interrupts the pitched sound in the "
            "separated vocal. The short G here is an editorial reading from the instrumental versions and A1.",
            37.51, 38.77, [37.815, 38.15625, 38.27, 38.4975, 38.725], 53, [3, 2, 1],
            [("Vocal stem", MEDIA / "stems/vocals.wav", False), ("Full mix", MEDIA / "reference.wav", False)])
    piano = [("Revised piano", ROOT / "build/audio" / PIANO, False)]
    if OLD.is_file():
        piano.append(("Earlier piano", OLD, False))
    example("Onde · 3:53",
            "The right hand plays F4–G4–F4–E♭4. The G lands just before the second beat. "
            "Listen above the rolling bass. The guide shows the revised score.",
            232.93, 234.57, [233.349, 233.773, 233.915, 234.198, 234.481], 65, [3, 2, 1], piano)
    template = (ROOT / "notes/yamato-turn.template.html").read_text()
    out = MUSIC / "turn.html"
    out.write_text(template.replace("/* EXAMPLES */", json.dumps(examples)))
    print(f"Wrote {out} ({out.stat().st_size/1e6:.1f} MB)")


if __name__ == "__main__":
    main()
