"""Pack the A1 comparison and score into a single offline HTML file."""

import base64
import json
from pathlib import Path
import re
import tempfile


NOTES = Path(__file__).resolve().parents[1] / "notes"
TEMPLATE = NOTES / "bby-a1-listen.template.html"
OUTPUT = NOTES / "bby-a1-listen.html"
FIRST = "../bkp/local/bby_a1_signal/short-v1/bby_a1-signal-and-answer.mp3"
EARLIER = "../bkp/local/bby_a1_signal/three-statements-v2/bby_a1-signal-and-answer.mp3"
BARCAROLA = "../bkp/local/bby_a1_signal/barcarola-v3/bby_a1-signal-and-answer.mp3"
INVENTION = "../bkp/local/bby_a1_signal/invention-v4/bby_a1-signal-and-answer.mp3"
BEFORE = "../bkp/local/bby_a1_signal/before-touch/bby_a1-signal-and-answer.mp3"
SHORT_BRIDGE = "../bkp/local/bby_a1_signal/before-development/bby_a1-signal-and-answer.mp3"
REGISTERS = "../bkp/local/bby_a1_signal/before-registri/bby_a1-signal-and-answer.mp3"
ASSET = re.compile(r"""(['"])(\.\./(?:build/audio|BBY_A|build/bby_a1_signal|bkp/local/bby_a1_signal/[\w-]+)/[\w.-]+\.(mp3|pdf))\1""")
MIME = {"mp3": "audio/mpeg", "pdf": "application/pdf"}


def main():
    page = TEMPLATE.read_text(encoding="utf-8")
    onde = json.loads((NOTES / "../build/bby_a1_signal/onde-notes.json").read_text())
    if len(onde) != 109 or any(not 21 <= key <= 108 or hand not in (0, 1) for key, hand in onde):
        raise ValueError("Rebuild the piano to refresh the Onde hand chart")
    page = page.replace("/* ONDE */", json.dumps(onde))
    # Historical recordings are optional on a fresh checkout.
    count = 7
    for name, file in [('previousSignal', EARLIER), ('barcarola', BARCAROLA),
                       ('invention', INVENTION), ('firstSignal', FIRST), ('beforeTouch', BEFORE),
                       ('shortBridge', SHORT_BRIDGE), ('priorScore', REGISTERS)]:
        if (NOTES / file).is_file():
            page = page.replace(f"const {name}=null;", f"const {name}='{file}';")
            count += 1
    assets = list(ASSET.finditer(page))
    tracks = {m[2] for m in assets if m[3] == "mp3"}
    if len(tracks) != count or len(assets) != count + 1 or sum(m[3] == "pdf" for m in assets) != 1:
        raise ValueError(f"Expected {count} distinct MP3s and one score PDF")

    # Stream the assets one by one. Leave the previous page usable if a render is missing.
    with tempfile.TemporaryDirectory(dir=NOTES) as folder:
        target = Path(folder) / OUTPUT.name
        with target.open("wb") as out:
            start = 0
            for match in assets:
                path = NOTES / match[2]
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
