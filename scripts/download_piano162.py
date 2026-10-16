#!/usr/bin/env python3
"""Fetch and verify Ivy Audio's authorized Piano in 162 Kronos package."""

from __future__ import annotations

import argparse
import hashlib
import os
from pathlib import Path, PurePosixPath
import sys
import tempfile
import urllib.request
import zipfile


SOURCE_URL = (
    "https://purgatorycreek.com/PCS-xtras/downloads/FreePianos/PianoIn162.zip"
)
EXPECTED_BYTES = 1_599_022_513
EXPECTED_SHA256 = "ae0927b9fd9a54120d5ed0bc4df04074cf18557c98ea1ae5d498c22fe45f65ac"
EXPECTED_ENTRIES = 2_680
EXPECTED_UNPACKED_BYTES = 3_722_035_705
CHUNK_BYTES = 8 * 1024 * 1024
PROGRESS_BYTES = 64 * 1024 * 1024


def safe_members(archive: zipfile.ZipFile) -> None:
    """Reject paths or links that could escape the chosen extraction folder."""
    for member in archive.infolist():
        path = PurePosixPath(member.filename)
        if path.is_absolute() or ".." in path.parts or "\x00" in member.filename:
            raise ValueError(f"unsafe archive path: {member.filename!r}")
        if path.parts and ":" in path.parts[0]:
            raise ValueError(f"unsafe archive drive path: {member.filename!r}")
        mode = member.external_attr >> 16
        if mode & 0o170000 == 0o120000:
            raise ValueError(f"archive symlink is not allowed: {member.filename!r}")


def sha256_file(path: Path) -> tuple[int, str]:
    digest = hashlib.sha256()
    count = 0
    with path.open("rb") as source:
        while block := source.read(CHUNK_BYTES):
            digest.update(block)
            count += len(block)
    return count, digest.hexdigest()


def verify_archive(path: Path) -> None:
    if not path.is_file():
        raise FileNotFoundError(path)
    count, actual_hash = sha256_file(path)
    if count != EXPECTED_BYTES or actual_hash != EXPECTED_SHA256:
        raise ValueError(
            f"archive mismatch at {path}: {count} bytes, sha256 {actual_hash}; "
            f"expected {EXPECTED_BYTES} bytes, sha256 {EXPECTED_SHA256}"
        )
    print(f"verified archive: {path} ({count:,} bytes, sha256 {actual_hash})")


def download(destination: Path) -> Path:
    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        verify_archive(destination)
        return destination
    fd, part_name = tempfile.mkstemp(
        prefix=f".{destination.name}.", suffix=".part", dir=destination.parent
    )
    part = Path(part_name)
    digest = hashlib.sha256()
    count = 0
    next_progress = PROGRESS_BYTES
    request = urllib.request.Request(
        SOURCE_URL,
        headers={"User-Agent": "bby-compose Piano162 acquisition/1.0"},
    )
    with os.fdopen(fd, "wb") as output, urllib.request.urlopen(
        request, timeout=60
    ) as response:
        content_length = response.headers.get("Content-Length")
        if content_length is None or int(content_length) != EXPECTED_BYTES:
            raise ValueError(
                f"unexpected Content-Length {content_length!r}; "
                f"expected {EXPECTED_BYTES} bytes"
            )
        while block := response.read(CHUNK_BYTES):
            output.write(block)
            digest.update(block)
            count += len(block)
            if count >= next_progress:
                print(f"downloaded {count:,}/{EXPECTED_BYTES:,} bytes", flush=True)
                next_progress += PROGRESS_BYTES
        output.flush()
        os.fsync(output.fileno())

    actual_hash = digest.hexdigest()
    if count != EXPECTED_BYTES:
        raise ValueError(f"received {count} bytes; expected {EXPECTED_BYTES}")
    if actual_hash != EXPECTED_SHA256:
        raise ValueError(
            f"SHA-256 mismatch: received {actual_hash}, expected {EXPECTED_SHA256}"
        )
    if destination.exists():
        raise FileExistsError(f"refusing to overwrite existing archive: {destination}")
    os.replace(part, destination)
    print(f"verified archive: {destination} ({count:,} bytes, sha256 {actual_hash})")
    return destination


def verify_and_extract(archive_path: Path, extract_to: Path) -> None:
    with zipfile.ZipFile(archive_path) as archive:
        entries = archive.infolist()
        unpacked = sum(member.file_size for member in entries)
        if len(entries) != EXPECTED_ENTRIES or unpacked != EXPECTED_UNPACKED_BYTES:
            raise ValueError(
                f"unexpected ZIP inventory: {len(entries)} entries, "
                f"{unpacked:,} uncompressed bytes"
            )
        safe_members(archive)
        bad_member = archive.testzip()
        if bad_member is not None:
            raise ValueError(f"ZIP CRC check failed for {bad_member!r}")
        if extract_to.exists() and any(extract_to.iterdir()):
            expected = {
                Path(member.filename): member.file_size
                for member in entries
                if not member.is_dir()
            }
            actual = {
                path.relative_to(extract_to): path.stat().st_size
                for path in extract_to.rglob("*")
                if path.is_file()
            }
            if expected == actual:
                print(f"verified existing extraction; leaving it unchanged: {extract_to}")
                return
            raise FileExistsError(
                f"refusing to overwrite non-empty, non-matching directory: {extract_to}"
            )
        extract_to.mkdir(parents=True, exist_ok=True)
        archive.extractall(extract_to)
    print(
        f"ZIP CRC check passed and extracted {EXPECTED_ENTRIES:,} files to {extract_to}"
    )


def main() -> int:
    repo = Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--archive",
        type=Path,
        default=repo / "instruments/downloads/PurgatoryCreek-PianoIn162-source.zip",
        help="destination for the verified source ZIP (must not already exist)",
    )
    parser.add_argument(
        "--extract-to",
        type=Path,
        default=repo / "instruments/piano-in-162/korg-original",
        help="empty directory to receive the Korg files",
    )
    parser.add_argument(
        "--archive-only",
        action="store_true",
        help="download and verify without extracting",
    )
    parser.add_argument(
        "--verify-only",
        action="store_true",
        help="verify the existing archive and ZIP CRCs without downloading or extracting",
    )
    args = parser.parse_args()
    instruments_root = (repo / "instruments").resolve()
    for candidate in (args.archive.resolve(), args.extract_to.resolve()):
        if candidate != instruments_root and instruments_root not in candidate.parents:
            raise ValueError(f"output must stay under {instruments_root}: {candidate}")
        if (repo / "BBY_A").resolve() in candidate.parents:
            raise ValueError(f"BBY_A is outside this script's scope: {candidate}")
    if args.verify_only:
        verify_archive(args.archive)
        with zipfile.ZipFile(args.archive) as archive:
            safe_members(archive)
            if len(archive.infolist()) != EXPECTED_ENTRIES:
                raise ValueError("ZIP entry count mismatch")
            if sum(item.file_size for item in archive.infolist()) != EXPECTED_UNPACKED_BYTES:
                raise ValueError("ZIP uncompressed size mismatch")
            bad_member = archive.testzip()
            if bad_member is not None:
                raise ValueError(f"ZIP CRC check failed for {bad_member!r}")
        print(f"ZIP CRC check passed: {EXPECTED_ENTRIES:,} files")
        return 0
    archive = download(args.archive)
    if not args.archive_only:
        verify_and_extract(archive, args.extract_to)
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as error:
        print(f"download_piano162: {error}", file=sys.stderr)
        raise SystemExit(1)
