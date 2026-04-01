#!/usr/bin/env bash
set -euo pipefail

CONTAINER_NAME="${CONTAINER_NAME:-cocoindex-code}"
WORKDIR="${1:-$(pwd)}"

echo "[1/4] Starting persistent cocoindex-code container..."
docker run -d \
  --name "${CONTAINER_NAME}" \
  --volume "${WORKDIR}:/workspace" \
  --volume cocoindex-db:/db \
  --volume cocoindex-model-cache:/root/.cache \
  ghcr.io/cocoindex-io/cocoindex-code:latest >/dev/null 2>&1 || true

echo "[2/4] Building index inside container..."
docker exec -it "${CONTAINER_NAME}" ccc index

echo "[3/4] Status..."
docker exec -it "${CONTAINER_NAME}" ccc status || true

echo "[4/4] Done."
echo
echo "Useful follow-ups:"
echo "  docker exec -it ${CONTAINER_NAME} ccc search \"FastAPI endpoint that loads Qwen3-TTS\""
echo "  docker exec -it ${CONTAINER_NAME} ccc doctor"
echo
echo "For MCP in OpenCode, use command:"
echo "  docker exec -i ${CONTAINER_NAME} ccc mcp"
