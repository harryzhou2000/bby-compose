#!/usr/bin/env python3
"""Prepare project-local LMMS 1.2.2 and build the native sfizz instrument."""

from __future__ import annotations

import argparse
import hashlib
import os
from pathlib import Path
import platform
import shutil
import subprocess
import sys
import tempfile
import urllib.request


ROOT = Path(__file__).resolve().parents[1]
TOOLS = ROOT / ".tools"
DOWNLOADS = TOOLS / "downloads"
LMMS_SOURCE = TOOLS / "lmms-src"
LMMS_BUILD = TOOLS / "lmms-build"
LMMS_ROOT = TOOLS / "lmms-root"
LMMS_APP = TOOLS / "lmms-app"
DEV_ROOT = TOOLS / "lmms-dev-root"
PLUGIN_DIR = TOOLS / "lmms-plugin-dir"
SFIZZ_PREFIX = TOOLS / "sfizz"
LMMS_COMMIT = "94363be152f526edba4e884264d891f1361cf54b"
# The Noble updates index no longer lists the headers used for these masters.
SNDFILE_SNAPSHOT = "https://snapshot.ubuntu.com/ubuntu/20250301T000000Z/pool/main/libs/libsndfile/"

# Ubuntu 24.04 Noble amd64 packages. Hashes are from the Noble package index.
PACKAGES = {
    "lmms": ("1.2.2+dfsg1-6build7", "472e07a088f948105d675cf60bef6898510a348a7fc06f317da2fc22816659c2"),
    "lmms-common": ("1.2.2+dfsg1-6build7", "cf5b1f0e65f8936e4effd5e1851ef7345d9e943593037c5df61aac875efdee5e"),
    "libsoundio2": ("2.0.0-2build3", "d099da861a86a43b7ec983421fb18d91b98be529efed2d3ebf2afb1c1818e0f3"),
    "libsndfile1-dev": ("1.2.2-1ubuntu5.24.04.1", "da967ba7202ba6da1aff42a63d34b1647ff3d2954924983ff0da7e763ca9670f"),
    "libsamplerate0-dev": ("0.2.2-4build1", "dbef2e4d948f1a01f31b0f9755a574a768c3969a9c8cbef0acd3928ffa2e0897"),
    "libfftw3-dev": ("3.3.10-1ubuntu3", "9161ed308c13a5f3b307eea91689796f32264d60200129065d8164b8d799e3dc"),
}


def run(command: list[str], *, cwd: Path = ROOT, env: dict[str, str] | None = None) -> None:
    print("+", " ".join(command), flush=True)
    subprocess.run(command, cwd=cwd, env=env, check=True)


def verify(path: Path, expected: str) -> None:
    actual = hashlib.sha256(path.read_bytes()).hexdigest()
    if actual != expected:
        raise SystemExit(f"SHA256 mismatch for {path.name}: expected {expected}, got {actual}")


def package_filename(name: str, version: str) -> str:
    arch = "all" if name == "lmms-common" else "amd64"
    return f"{name}_{version}_{arch}.deb"


def prepare_packages() -> None:
    DOWNLOADS.mkdir(parents=True, exist_ok=True)
    for name, (version, digest) in PACKAGES.items():
        package = DOWNLOADS / package_filename(name, version)
        if not package.exists() and name == "libsndfile1-dev":
            with tempfile.TemporaryDirectory(dir=DOWNLOADS) as temporary:
                staged = Path(temporary) / package.name
                with urllib.request.urlopen(SNDFILE_SNAPSHOT + package.name, timeout=60) as response:
                    staged.write_bytes(response.read())
                verify(staged, digest)
                staged.replace(package)
        elif not package.exists():
            run(["apt-get", "download", f"{name}={version}"], cwd=DOWNLOADS)
        verify(package, digest)

    LMMS_ROOT.mkdir(parents=True, exist_ok=True)
    DEV_ROOT.mkdir(parents=True, exist_ok=True)
    for name in ("lmms", "lmms-common", "libsoundio2"):
        version, _ = PACKAGES[name]
        run(["dpkg-deb", "-x", str(DOWNLOADS / package_filename(name, version)), str(LMMS_ROOT)])
    for name in ("libsndfile1-dev", "libsamplerate0-dev", "libfftw3-dev"):
        version, _ = PACKAGES[name]
        run(["dpkg-deb", "-x", str(DOWNLOADS / package_filename(name, version)), str(DEV_ROOT)])


def prepare_source() -> None:
    if not (LMMS_SOURCE / ".git").exists():
        if LMMS_SOURCE.exists():
            shutil.rmtree(LMMS_SOURCE)
        run([
            "git", "clone", "--filter=blob:none", "--no-checkout",
            "https://github.com/LMMS/lmms.git", str(LMMS_SOURCE),
        ])
        run(["git", "-C", str(LMMS_SOURCE), "checkout", "--detach", LMMS_COMMIT])
    actual = subprocess.check_output(["git", "-C", str(LMMS_SOURCE), "rev-parse", "HEAD"], text=True).strip()
    if actual != LMMS_COMMIT:
        raise SystemExit(f"LMMS source mismatch: expected {LMMS_COMMIT}, got {actual}")
    rpmalloc = LMMS_SOURCE / "src/3rdparty/rpmalloc/rpmalloc"
    if not (rpmalloc / "rpmalloc.c").is_file():
        run(["git", "-C", str(LMMS_SOURCE), "submodule", "update", "--init", "src/3rdparty/rpmalloc/rpmalloc"])
    mixer = LMMS_SOURCE / "src/core/Mixer.cpp"
    original = "m_numWorkers( QThread::idealThreadCount()-1 )"
    previous = "m_numWorkers( renderOnly ? qMin(3, QThread::idealThreadCount()-1) : QThread::idealThreadCount()-1 )"
    # For host comparisons, let the mixer run all jobs inline in a stable
    # order. sfizz's randomized regions share a generator across parts.
    patched = ('m_numWorkers( renderOnly ? (qEnvironmentVariableIntValue("BBY_LMMS_SERIAL") ? 0 : '
               'qMin(3, QThread::idealThreadCount()-1)) : QThread::idealThreadCount()-1 )')
    text = mixer.read_text()
    if previous in text:
        mixer.write_text(text.replace(previous, patched))
    elif original in text:
        mixer.write_text(text.replace(original, patched))
    elif patched not in text:
        raise SystemExit("Pinned LMMS offline worker patch no longer matches")


def prepare_lmms_headers() -> None:
    env = os.environ.copy()
    env["PKG_CONFIG_PATH"] = str(DEV_ROOT / "usr/lib/x86_64-linux-gnu/pkgconfig")
    link_dir = TOOLS / "lmms-link-libs"
    link_dir.mkdir(exist_ok=True)
    for name, version in (("samplerate", "0"), ("sndfile", "1")):
        link = link_dir / f"lib{name}.so"
        if not link.exists():
            link.symlink_to(f"/usr/lib/x86_64-linux-gnu/lib{name}.so.{version}")
    options = [
        "-DWANT_QT5=ON", "-DWANT_ALSA=OFF", "-DWANT_CALF=OFF", "-DWANT_CAPS=OFF",
        "-DWANT_CARLA=OFF", "-DWANT_CMT=OFF", "-DWANT_JACK=OFF", "-DWANT_MP3LAME=OFF",
        "-DWANT_OGGVORBIS=OFF", "-DWANT_PULSEAUDIO=OFF", "-DWANT_PORTAUDIO=OFF",
        "-DWANT_SNDIO=OFF", "-DWANT_SOUNDIO=OFF", "-DWANT_SDL=OFF", "-DWANT_SF2=OFF",
        "-DWANT_GIG=OFF", "-DWANT_STK=OFF", "-DWANT_SWH=OFF", "-DWANT_TAP=OFF",
        "-DWANT_VST=OFF", "-DWANT_VST_NOWINE=OFF", "-DBUNDLE_QT_TRANSLATIONS=OFF",
    ]
    run([
        "cmake", "-S", str(LMMS_SOURCE), "-B", str(LMMS_BUILD),
        f"-DCMAKE_INSTALL_PREFIX={LMMS_ROOT / 'usr'}", "-DCMAKE_BUILD_TYPE=Release",
        f"-DCMAKE_CXX_FLAGS=-I{DEV_ROOT / 'usr/include'}",
        f"-DCMAKE_EXE_LINKER_FLAGS=-L{link_dir}", *options,
    ], env=env)


def build_plugin() -> None:
    if not (SFIZZ_PREFIX / "include/sfizz.h").is_file() or not (SFIZZ_PREFIX / "lib/libsfizz.so").exists():
        run([sys.executable, str(ROOT / "scripts/bootstrap_sfizz.py")])
    output = PLUGIN_DIR / "libbbysfizz.so"
    PLUGIN_DIR.mkdir(parents=True, exist_ok=True)
    LMMS_APP.mkdir(parents=True, exist_ok=True)
    # Keep the plugin search path private. LMMS also scans ../lib/lmms beside
    # its executable, so a project-local launcher location avoids unrelated
    # optional plugins and their missing-dependency warnings.
    shutil.copy2(LMMS_BUILD / "lmms", LMMS_APP / "lmms")
    cflags = subprocess.check_output(["pkg-config", "--cflags", "Qt5Widgets", "Qt5Xml"], text=True).split()
    source = ROOT / "plugins/lmms_sfizz/BbySfizz.cpp"
    object_file = LMMS_BUILD / "BbySfizz.o"
    includes = [
        LMMS_SOURCE / "include", LMMS_SOURCE / "src/gui", LMMS_BUILD,
        LMMS_BUILD / "include", LMMS_SOURCE, DEV_ROOT / "usr/include", SFIZZ_PREFIX / "include",
    ]
    compile_command = [
        os.environ.get("CXX", "c++"), "-std=c++11", "-fno-exceptions", "-fPIC", "-DPIC",
        "-DPLUGIN_NAME=bbysfizz", "-Wall", "-Werror=unused-function", "-Wno-sign-compare",
        "-Wno-strict-overflow", "-Wno-array-bounds",
        *(f"-I{path}" for path in includes), *cflags, "-c", str(source), "-o", str(object_file),
    ]
    run(compile_command)
    run([
        os.environ.get("CXX", "c++"), "-shared", str(object_file),
        f"-L{SFIZZ_PREFIX / 'lib'}", "-lsfizz", "-Wl,-rpath,$ORIGIN/../sfizz/lib",
        "-o", str(output),
    ])
    print(f"LMMS executable: {LMMS_APP / 'lmms'}")
    print(f"LMMS data:       {LMMS_ROOT / 'usr/share/lmms'}")
    print(f"LMMS plugin:     {PLUGIN_DIR}")
    print(f"sfizz library:   {SFIZZ_PREFIX / 'lib/libsfizz.so'}")
    print(
        "Render with: LD_LIBRARY_PATH=.tools/lmms-root/usr/lib/x86_64-linux-gnu "
        "LMMS_DATA_DIR=.tools/lmms-root/usr/share/lmms "
        "LMMS_PLUGIN_DIR=.tools/lmms-plugin-dir QT_QPA_PLATFORM=offscreen "
        ".tools/lmms-app/lmms --config <workdir>/lmmsrc.xml render <project.mmpz> "
        "-o <output.wav> -f wav -s 44100"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--skip-download", action="store_true", help="reuse the already verified local packages/source")
    args = parser.parse_args()
    if platform.system() != "Linux" or platform.machine() != "x86_64":
        raise SystemExit("This bootstrap targets Linux x86_64 on Ubuntu 24.04.")
    if not args.skip_download:
        prepare_packages()
    prepare_source()
    prepare_lmms_headers()
    # The machine can expose dozens of cores, but this score has only three
    # independent instrument streams. Bound offline mixer workers to avoid
    # waking a machine-sized pool for every 512-frame block.
    run(["cmake", "--build", str(LMMS_BUILD), "--target", "lmms", "--parallel", "8"])
    build_plugin()


if __name__ == "__main__":
    main()
