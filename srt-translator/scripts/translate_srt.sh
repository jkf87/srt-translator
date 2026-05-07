#!/usr/bin/env bash
# translate_srt.sh — Helper to set up output paths for srt-translator skill
# Usage: bash translate_srt.sh <srt_file_path> [lang_code ...]
# If no lang codes given, prints paths for all 17 default languages.
#
# Output (one line per language):
#   <lang_code> <output_path>

SRT_PATH="$1"
shift

if [[ -z "$SRT_PATH" ]]; then
  echo "Usage: $0 <srt_file_path> [lang_code ...]" >&2
  exit 1
fi

DIR="$(dirname "$SRT_PATH")"
STEM="$(basename "$SRT_PATH" .srt)"
OUT_DIR="${DIR}/${STEM}_번역"

mkdir -p "$OUT_DIR"

DEFAULT_LANGS=(de ru vi bg es ar en uk it id zh ja th tr pt pl fr)
LANGS=("$@")
[[ ${#LANGS[@]} -eq 0 ]] && LANGS=("${DEFAULT_LANGS[@]}")

for LANG in "${LANGS[@]}"; do
  echo "${LANG} ${OUT_DIR}/${STEM}_${LANG}.srt"
done
