"""Pack the A1 comparison and score into a single offline HTML file."""

import base64
import json
from pathlib import Path
import re
import subprocess
import tempfile


NOTES = Path(__file__).resolve().parents[1] / "notes"
TEMPLATE = NOTES / "bby-a1-listen.template.html"
OUTPUT = NOTES / "bby-a1-listen.html"
ASSET = re.compile(r"""(['"])(\.\./(?:build/audio|BBY_A|build/bby_a1_signal)/[\w.-]+\.(mp3|pdf))\1""")
MIME = {"mp3": "audio/mpeg", "pdf": "application/pdf"}


def listening_copy(path, folder):
    """Encode the current piano masters once, leaving both MP3 references intact."""
    wav = path.with_suffix(".wav")
    if path.suffix != ".mp3" or path.parent.name != "audio" or not wav.is_file():
        return path
    dest = folder / path.name
    subprocess.run(["ffmpeg", "-nostdin", "-v", "error", "-i", wav,
                    "-map", "0:a:0", "-map_metadata", "-1", "-c:a", "libmp3lame",
                    "-b:a", "160k", dest], check=True)
    return dest


def main():
    page = TEMPLATE.read_text(encoding="utf-8")
    onde = json.loads((NOTES / "../build/bby_a1_signal/onde-notes.json").read_text())
    if len(onde) != 109 or any(not 21 <= key <= 108 or hand not in (0, 1) for key, hand in onde):
        raise ValueError("Rebuild the piano to refresh the Onde hand chart")
    page = page.replace("/* ONDE */", json.dumps(onde))
    assets = list(ASSET.finditer(page))
    tracks = {m[2] for m in assets if m[3] == "mp3"}
    if len(tracks) != 6 or len(assets) != 7 or sum(m[3] == "pdf" for m in assets) != 1:
        raise ValueError("Expected six distinct current MP3s and one score PDF")

    # Stream the assets one by one. Leave the previous page usable if a render is missing.
    with tempfile.TemporaryDirectory(dir=NOTES) as folder:
        target = Path(folder) / OUTPUT.name
        with target.open("wb") as out:
            start = 0
            for match in assets:
                path = listening_copy(NOTES / match[2], Path(folder))
                if not path.is_file() or not path.stat().st_size:
                    raise FileNotFoundError(f"Missing or empty listening asset {path.resolve()}")
                out.write(page[start:match.start(2)].encode())
                out.write(f"data:{MIME[match[3]]};base64,".encode())
                out.write(base64.b64encode(path.read_bytes()))
                start = match.end(2)
            out.write(page[start:].encode())
        target.replace(OUTPUT)
    print(f"Wrote {OUTPUT} ({OUTPUT.stat().st_size / 1e6:.1f} MB)")


if __name__ == "__main__":
    main()
