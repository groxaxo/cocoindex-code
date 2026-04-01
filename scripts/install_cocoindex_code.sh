#!/usr/bin/env bash
set -euo pipefail

echo "[1/6] Checking for pipx or uv..."
if command -v pipx >/dev/null 2>&1; then
  INSTALL_MODE="pipx"
elif command -v uv >/dev/null 2>&1; then
  INSTALL_MODE="uv"
else
  echo "Neither pipx nor uv was found."
  echo "Install one of them first, then rerun this script."
  exit 1
fi

echo "[2/6] Installing cocoindex-code via ${INSTALL_MODE}..."
if [[ "${INSTALL_MODE}" == "pipx" ]]; then
  pipx install cocoindex-code || pipx upgrade cocoindex-code
else
  uv tool install --upgrade cocoindex-code --prerelease explicit --with "cocoindex>=1.0.0a24"
fi

echo "[3/6] Verifying ccc is available..."
command -v ccc >/dev/null 2>&1 || {
  echo "ccc command not found after install."
  exit 1
}

echo "[4/6] Showing version info..."
ccc --help >/dev/null 2>&1 || true

echo "[5/6] Running lightweight diagnostics..."
ccc doctor || true

echo "[6/6] Done."
echo
echo "Next steps:"
echo "  1. Copy config/opencode.json into your workspace root as opencode.json"
echo "  2. Run: ccc index"
echo "  3. Run: ccc status"
echo "  4. Start: opencode"
