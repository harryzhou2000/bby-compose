---
name: audio-embed
description: "Deprecated. Use the native audio() helper in functions.exec for audio input. This skill documents the legacy conversion script."
---

# Audio Embed (deprecated)

Use the native `audio()` helper in `functions.exec` for new work. It accepts an
audio data URL or an MCP audio content block. For example, pass an audio block
from a tool result directly to `audio(block)`, or use the following form when
you have base64-encoded MP3 bytes.

```javascript
audio({ type: "audio", data: mp3Base64, mimeType: "audio/mp3" });
```

For a local file, read or transcode the desired excerpt first. The helper
expects audio data, so a filesystem path alone is insufficient. The optional
script below remains available for existing workflows.

## Legacy script requirements

The skill's helper script uses **Python standard library only**, with external command-line dependencies on `ffmpeg` and `ffprobe`:

- **ffmpeg** (with `libmp3lame` or `libopus`) available on system `PATH`.
- **ffprobe** available on system `PATH` to probe duration and stream parameters.
- Verify availability before first use: `which ffmpeg ffprobe`.

## Data Flow: From Python to Codex Model Context

Audio ingestion moves across three stages:

1. **Local Transcoding & Base64 Encoding (Python + ffmpeg):**
   `scripts/embed_audio.py` reads the target audio file, invokes `ffmpeg` via standard-library `subprocess` to transcode/resample/compress into a lightweight format (default: mono 24 kHz MP3, dynamically budgeted to ~3 MB payload), base64-encodes the bytes, and outputs an RFC 2397 data URL (`data:audio/mp3;base64,...`) or JSON.
2. **Bridge via Codex Tool Output (`tools.exec_command`):**
   Inside the `exec` V8 isolate, `await tools.exec_command({ cmd: "python3 .../embed_audio.py <file> --json" })` captures stdout into `res.output`.
3. **Multimodal Audio Block Injection (`audio()` helper):**
   Calling the global `audio(dataUrl)` inside the isolate triggers the Codex runtime to append an `AudioContent` block (`{ type: "audio", data: "<base64>", mimeType: "audio/mp3" }`) to the current tool output. When the tool call finishes, the Codex harness feeds these audio tokens directly into the model's multimodal audio encoder.

## Usage in Code Mode (`exec`)

```javascript
const res = await tools.exec_command({
  cmd: 'python3 .codex/skills/audio-embed/scripts/embed_audio.py "/path/to/file.mp3" --json'
});
const meta = JSON.parse(res.output);

// Transfer into model multimodal input:
audio(meta.data_url);

text(`Loaded audio: ${meta.source_path} (${meta.duration_seconds.toFixed(1)}s, ${meta.bitrate})`);
```

## Script Options (`scripts/embed_audio.py`)

- `--bitrate auto|64k|96k|128k`: Default `auto` budgets bitrate to stay within ~3 MB base64 size limit regardless of length.
- `--start <sec>` (`-ss`): Offset start time.
- `--duration <sec>` (`-t`): Slice duration to inspect specific passages.
- `--json`: Returns metadata JSON (`duration_seconds`, `bitrate`, `size_bytes`, `data_url`).
- `--format mp3|opus|wav`: Output format (default: `mp3`).

## Desktop Markdown Playback

To simultaneously embed an inline playable widget for the human user in the Codex desktop app, use markdown image syntax with an absolute file path:

```markdown
![Audio Title](/absolute/path/to/file.mp3)
```

