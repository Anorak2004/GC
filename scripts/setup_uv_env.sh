#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REQ_FILE="$ROOT_DIR/DEIM_2280056729/requirements.txt"
TMP_REQ=""

if ! command -v uv >/dev/null 2>&1; then
  echo "Error: uv is not installed. Install uv first: https://docs.astral.sh/uv/"
  exit 1
fi

SKIP_MMCV="${SKIP_MMCV:-1}"

if [[ "$SKIP_MMCV" == "1" ]]; then
  TMP_REQ="$(mktemp)"
  awk '!/^mmengine==/ && !/^mmcv==/' "$REQ_FILE" > "$TMP_REQ"
  USE_REQ="$TMP_REQ"
  echo "[setup] SKIP_MMCV=1 -> mmengine/mmcv are skipped by default."
  echo "[setup] Set SKIP_MMCV=0 to install full dependency set."
else
  USE_REQ="$REQ_FILE"
fi

uv venv "$ROOT_DIR/.venv" --python 3.11
source "$ROOT_DIR/.venv/bin/activate"
uv pip install --upgrade pip setuptools wheel
uv pip install -r "$USE_REQ"
uv pip install -e "$ROOT_DIR/pycocoeval-2280056729"

if [[ -n "$TMP_REQ" && -f "$TMP_REQ" ]]; then
  rm -f "$TMP_REQ"
fi

echo "[setup] Environment ready: $ROOT_DIR/.venv"
