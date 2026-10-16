#!/usr/bin/env python3
"""Build the pinned sfizz source into this checkout's ignored .tools tree."""

from __future__ import annotations

import argparse
import os
from pathlib import Path
import shutil
import subprocess


ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "vendor" / "sfizz"
PATCHED_SOURCE = ROOT / ".tools" / "sfizz-src"
BUILD = ROOT / ".tools" / "sfizz-patched-build"
PREFIX = ROOT / ".tools" / "sfizz"


def run(command: list[str]) -> None:
    print("+", " ".join(command), flush=True)
    subprocess.run(command, cwd=ROOT, check=True)


def prepare_source() -> None:
    # Keep the pinned source submodule clean. At a chunk boundary, delay can
    # reach zero without becoming negative. sfizz 1.2.3 then refuses note-off
    # forever, leaving an active voice and a constant sample-end DC value.
    shutil.copytree(SOURCE, PATCHED_SOURCE, dirs_exist_ok=True,
                    ignore=shutil.ignore_patterns(".git"))
    envelope = PATCHED_SOURCE / "src/sfizz/ADSREnvelope.cpp"
    original = "releaseDelay == 0 && delay < 0"
    patched = "releaseDelay == 0 && delay <= 0"
    text = envelope.read_text()
    if text.count(original) != 1:
        raise SystemExit("Pinned sfizz envelope boundary patch no longer matches")
    envelope.write_text(text.replace(original, patched))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--jobs",
        type=int,
        default=min(8, os.cpu_count() or 1),
        help="parallel build jobs (default: up to 8)",
    )
    args = parser.parse_args()
    if not SOURCE.joinpath("CMakeLists.txt").is_file():
        raise SystemExit("vendor/sfizz is missing; initialize submodules first")
    if args.jobs < 1:
        raise SystemExit("--jobs must be at least 1")
    prepare_source()

    run(
        [
            "cmake",
            "-S",
            str(PATCHED_SOURCE),
            "-B",
            str(BUILD),
            "-DCMAKE_BUILD_TYPE=Release",
            f"-DCMAKE_INSTALL_PREFIX={PREFIX}",
            "-DSFIZZ_JACK=OFF",
            "-DSFIZZ_RENDER=OFF",
            "-DSFIZZ_BENCHMARKS=OFF",
            "-DSFIZZ_TESTS=OFF",
            "-DSFIZZ_DEMOS=OFF",
            "-DSFIZZ_DEVTOOLS=OFF",
            "-DSFIZZ_SHARED=ON",
            "-DSFIZZ_USE_SNDFILE=OFF",
            # Source dependencies are pinned as submodules in the outer repo.
            # This avoids CMake's check mutating nested .git configuration.
            "-DSFIZZ_GIT_SUBMODULE_CHECK=OFF",
        ]
    )
    run(["cmake", "--build", str(BUILD), "--target", "sfizz_shared", "--parallel", str(args.jobs)])
    run(["cmake", "--install", str(BUILD)])


if __name__ == "__main__":
    main()
