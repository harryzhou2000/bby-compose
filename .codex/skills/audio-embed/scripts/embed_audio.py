#!/usr/bin/env python3
"""
embed_audio.py: Prepare and format local audio files for multimodal LLM context.

Converts and compresses audio files using ffmpeg, producing an RFC 2397 data URL
ready to be passed directly to the global audio() helper or tool responses.
"""

import argparse
import base64
import json
import os
import shutil
import subprocess
import sys
import tempfile


def get_media_info(path):
    """Retrieve duration and stream info via ffprobe."""
    cmd = [
        "ffprobe",
        "-v", "error",
        "-show_entries", "format=duration,bit_rate,size:stream=codec_name,sample_rate,channels",
        "-of", "json",
        path
    ]
    try:
        res = subprocess.run(cmd, capture_output=True, text=True, check=True)
        return json.loads(res.stdout)
    except Exception as e:
        sys.stderr.write(f"Warning: ffprobe failed on {path}: {e}\n")
        return {}


def choose_bitrate(duration_sec, max_bytes=3_000_000):
    """
    Select an audio bitrate (kbps) to ensure the compressed audio fits
    comfortably within max_bytes budget for base64 encoding into context.
    """
    if duration_sec <= 0:
        return 64
    # max_bytes * 8 bits / duration_sec = max bits per second
    calc_kbps = int((max_bytes * 8) / duration_sec / 1000)
    if calc_kbps >= 128:
        return 128
    elif calc_kbps >= 96:
        return 96
    elif calc_kbps >= 64:
        return 64
    elif calc_kbps >= 48:
        return 48
    elif calc_kbps >= 32:
        return 32
    else:
        return max(16, calc_kbps)


def main():
    parser = argparse.ArgumentParser(description="Convert and embed audio for LLM context.")
    parser.add_argument("path", help="Path to input audio file")
    parser.add_argument("--start", "-ss", help="Start offset in seconds or HH:MM:SS")
    parser.add_argument("--duration", "-t", help="Duration to extract in seconds or HH:MM:SS")
    parser.add_argument("--bitrate", "-b", help="Target audio bitrate (e.g. 64k, 96k, auto)", default="auto")
    parser.add_argument("--channels", "-ac", type=int, default=1, help="Number of audio channels (1=mono, 2=stereo, default: 1)")
    parser.add_argument("--sample-rate", "-ar", type=int, default=24000, help="Sample rate in Hz (default: 24000)")
    parser.add_argument("--format", "-f", default="mp3", choices=["mp3", "opus", "wav"], help="Output format (default: mp3)")
    parser.add_argument("--max-size-kb", type=int, default=3000, help="Max file size in KB before base64 (default: 3000)")
    parser.add_argument("--json", action="store_true", help="Output JSON with metadata and data_url")
    parser.add_argument("--out-file", help="Optionally write compressed audio to a specific file")

    args = parser.parse_args()

    input_path = os.path.abspath(args.path)
    if not os.path.exists(input_path):
        sys.stderr.write(f"Error: file not found: {input_path}\n")
        sys.exit(1)

    if not shutil.which("ffmpeg"):
        sys.stderr.write("Error: ffmpeg not found in PATH\n")
        sys.exit(1)

    info = get_media_info(input_path)
    duration = 0.0
    if "format" in info and "duration" in info["format"]:
        try:
            duration = float(info["format"]["duration"])
        except ValueError:
            duration = 0.0

    extract_duration = duration
    if args.duration:
        try:
            extract_duration = float(args.duration)
        except ValueError:
            pass

    if args.bitrate == "auto":
        bitrate_kbps = choose_bitrate(extract_duration, max_bytes=args.max_size_kb * 1024)
        bitrate_str = f"{bitrate_kbps}k"
    else:
        bitrate_str = args.bitrate

    # Prepare ffmpeg command
    fd, tmp_out = tempfile.mkstemp(suffix=f".{args.format}")
    os.close(fd)

    try:
        cmd = ["ffmpeg", "-y", "-v", "error"]
        if args.start:
            cmd.extend(["-ss", str(args.start)])
        cmd.extend(["-i", input_path])
        if args.duration:
            cmd.extend(["-t", str(args.duration)])

        cmd.extend(["-ac", str(args.channels)])
        cmd.extend(["-ar", str(args.sample_rate)])

        if args.format == "mp3":
            cmd.extend(["-c:a", "libmp3lame", "-b:a", bitrate_str, "-f", "mp3"])
            mime = "audio/mp3"
        elif args.format == "opus":
            cmd.extend(["-c:a", "libopus", "-b:a", bitrate_str, "-f", "opus"])
            mime = "audio/opus"
        elif args.format == "wav":
            cmd.extend(["-c:a", "pcm_s16le", "-f", "wav"])
            mime = "audio/wav"

        cmd.append(tmp_out)

        subprocess.run(cmd, check=True)

        if args.out_file:
            shutil.copyfile(tmp_out, args.out_file)

        with open(tmp_out, "rb") as f:
            raw_bytes = f.read()

        b64 = base64.b64encode(raw_bytes).decode("ascii")
        data_url = f"data:{mime};base64,{b64}"

        out_info = get_media_info(tmp_out)
        out_duration = duration
        if "format" in out_info and "duration" in out_info["format"]:
            try:
                out_duration = float(out_info["format"]["duration"])
            except ValueError:
                pass

        if args.json:
            result = {
                "source_path": input_path,
                "format": args.format,
                "mime_type": mime,
                "channels": args.channels,
                "sample_rate": args.sample_rate,
                "bitrate": bitrate_str,
                "duration_seconds": out_duration,
                "size_bytes": len(raw_bytes),
                "data_url": data_url
            }
            print(json.dumps(result))
        else:
            print(data_url)

    finally:
        if os.path.exists(tmp_out):
            os.remove(tmp_out)


if __name__ == "__main__":
    main()

