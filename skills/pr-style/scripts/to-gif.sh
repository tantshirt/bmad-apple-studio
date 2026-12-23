#!/usr/bin/env bash
# Turn a screen recording into a small GIF for a PR.
#   to-gif.sh <input.webm|mp4|mov> [width=760] [fps=12] [output.gif]
set -euo pipefail
in="${1:?usage: to-gif.sh <video> [width] [fps] [out.gif]}"
width="${2:-760}"
fps="${3:-12}"
out="${4:-${in%.*}.gif}"
command -v ffmpeg >/dev/null || { echo "ffmpeg not found: brew install ffmpeg" >&2; exit 1; }
filters="fps=${fps},scale=${width}:-1:flags=lanczos"
ffmpeg -loglevel error -y -i "$in" \
  -vf "${filters},split[a][b];[a]palettegen=max_colors=128:stats_mode=diff[p];[b][p]paletteuse=dither=bayer:bayer_scale=5:diff_mode=rectangle" \
  -loop 0 "$out"
size=$(du -k "$out" | cut -f1)
echo "$out (${size} KB)"
if [ "$size" -gt 2048 ]; then
  echo "Over 2 MB. Try: to-gif.sh \"$in\" 600 10" >&2
fi
