#!/usr/bin/env bash
# Typeset meme captions onto a source image.
#
#   scripts/render.sh <source.png> <out.png> "<bottom text>" ["<top text>"]
#
# Captions use Impact, white fill on a black stroke, sized from the image width. Use \n in the
# text for a line break. Override the auto size with POINTSIZE=<px>.
set -euo pipefail

if [ "$#" -lt 3 ]; then
  sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'
  exit 64
fi

source=$1
out=$2
bottom=$3
top=${4:-}

command -v magick >/dev/null || { echo "render.sh needs ImageMagick 7 (magick)" >&2; exit 69; }

dimensions=$(magick identify -format "%w %h" "$source[0]")
read -r width height <<<"$dimensions"
pointsize=${POINTSIZE:-$(( width / 14 ))}
stroke=$(( pointsize / 14 ))
if (( stroke < 2 )); then stroke=2; fi
textwidth=$(( width - width / 8 ))

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

typeset_caption() {
  magick -background none -fill white -stroke black -strokewidth "$stroke" \
    -font Impact -pointsize "$pointsize" -size "${textwidth}x" \
    caption:"$2" -trim +repage "$1"
}

layers=()
if [ -n "$top" ]; then
  typeset_caption "$work/top.png" "$top"
  layers+=("$work/top.png" -gravity north -geometry "+0+$(( height / 16 ))" -composite)
fi
typeset_caption "$work/bottom.png" "$bottom"
layers+=("$work/bottom.png" -gravity south -geometry "+0+$(( height / 18 ))" -composite)

# Output carries no metadata: no profiles, comments, timestamps, resolution, or text chunks.
magick "$source" "${layers[@]}" \
  -strip \
  -define png:exclude-chunks=date,time \
  -define png:exclude-chunk=all \
  "$out"

# Fail loudly if any ancillary chunk survived. Only image data is allowed.
if command -v python3 >/dev/null; then
  python3 - "$out" <<'PY' || exit 65
import struct, sys

ALLOWED = {"IHDR", "IDAT", "IEND", "PLTE", "tRNS"}
path = sys.argv[1]
data = open(path, "rb").read()
if data[:8] != b"\x89PNG\r\n\x1a\n":
    sys.exit("render.sh: output is not a PNG: " + path)
i, extras = 8, []
while i < len(data):
    length = struct.unpack(">I", data[i:i + 4])[0]
    kind = data[i + 4:i + 8].decode("latin-1")
    if kind not in ALLOWED:
        extras.append(kind)
    i += 12 + length
if extras:
    sys.stderr.write("render.sh: metadata chunks survived: %s\n" % ", ".join(sorted(set(extras))))
    sys.exit(1)
PY
fi
