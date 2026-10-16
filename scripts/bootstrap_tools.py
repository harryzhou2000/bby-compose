"""Project-local native tools for Linux x86_64; never installs system packages."""
from pathlib import Path
import hashlib
import platform
import subprocess
import tarfile
import urllib.request

ROOT = Path(__file__).resolve().parents[1]
DOWNLOADS = ROOT / ".tools/downloads"
LILYPOND = "lilypond-2.26.0-linux-x86_64.tar.gz"
LILY_SHA = "cd8a097a9f52cb2b9f4e7914774786f203f4fc61fcd299afcbb63c23fa5c6b24"
FLUID = "fluidsynth_2.3.4-1build3_amd64.deb"
FLUID_SHA = "c91c2528fed6d2ec97ba65dc6cba93c6a2096ea3147e47889a420bb9df8f36b0"


def verify(path, expected):
    actual = hashlib.sha256(path.read_bytes()).hexdigest()
    if actual != expected:
        raise ValueError(f"Checksum mismatch for {path}: {actual}")


def main():
    if platform.system() != "Linux" or platform.machine() != "x86_64":
        raise SystemExit("This bootstrap targets Linux x86_64; install native tools or set LILYPOND/FLUIDSYNTH.")
    DOWNLOADS.mkdir(parents=True, exist_ok=True)
    lily = DOWNLOADS / LILYPOND
    if not lily.exists():
        url = f"https://gitlab.com/lilypond/lilypond/-/releases/v2.26.0/downloads/{LILYPOND}"
        with urllib.request.urlopen(url, timeout=60) as response:
            lily.write_bytes(response.read())
    verify(lily, LILY_SHA)
    if not (ROOT / ".tools/lilypond-2.26.0/bin/lilypond").exists():
        with tarfile.open(lily) as archive:
            archive.extractall(ROOT / ".tools", filter="data")
    fluid = DOWNLOADS / FLUID
    if not fluid.exists():
        subprocess.run(["apt-get", "download", "fluidsynth=2.3.4-1build3"], cwd=DOWNLOADS, check=True)
    verify(fluid, FLUID_SHA)
    native_root = ROOT / ".tools/usr-root"
    native_root.mkdir(exist_ok=True)
    subprocess.run(["dpkg-deb", "-x", str(fluid), str(native_root)], check=True)
    print("LilyPond 2.26.0 and FluidSynth 2.3.4 ready in .tools/")
    print("FluidSynth uses the host libfluidsynth3 and its dependencies; see README.md.")


if __name__ == "__main__":
    main()
