#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg is required but not installed."
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "Error: python3 is required but not installed."
  exit 1
fi

BIN_DIR="${HOME}/.local/bin"
THUMB_DIR="${HOME}/.local/share/thumbnailers"
BIN_PATH="${BIN_DIR}/psd-thumbnailer"
THUMB_PATH="${THUMB_DIR}/psd-ffmpeg.thumbnailer"

mkdir -p "${BIN_DIR}" "${THUMB_DIR}"
install -m 0755 "${ROOT_DIR}/psd-thumbnailer" "${BIN_PATH}"

sed "s|%BIN_PATH%|${BIN_PATH}|g" "${ROOT_DIR}/psd-ffmpeg.thumbnailer" > "${THUMB_PATH}"
chmod 0644 "${THUMB_PATH}"

mkdir -p "${HOME}/.cache/thumbnails"
rm -rf "${HOME}/.cache/thumbnails/"*

echo "Installed:"
echo "  ${BIN_PATH}"
echo "  ${THUMB_PATH}"
echo
echo "Next steps:"
echo "  1) Restart Nemo: nemo -q"
echo "  2) Reopen Nemo and browse PSD files."
