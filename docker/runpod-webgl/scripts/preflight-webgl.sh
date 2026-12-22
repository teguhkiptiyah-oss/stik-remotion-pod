#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="${1:-/workspace/repo/stik-remotion}"
COMP_ID="${2:-BadgirShort}"

cd "$REPO_DIR"
mkdir -p /workspace/out /workspace/logs

echo "[1/3] Cek /dev/dri & nvidia-smi"
ls -la /dev/dri || true
nvidia-smi -L

echo "[2/3] Smoke test 5 frame (0-4) dengan --concurrency=1 --gl=angle"
node ./node_modules/@remotion/cli/remotion-cli.js render src/index.ts "$COMP_ID" /workspace/out/smoke-0-4.mp4 \
  --frames=0-4 --codec=h264 --concurrency=1 --gl=angle \
  --chromium-arg="--use-gl=angle" \
  --chromium-arg="--use-angle=vulkan" \
  --chromium-arg="--enable-unsafe-swiftshader=0" \
  --chromium-arg="--ignore-gpu-blocklist" \
  --log=verbose > /workspace/logs/smoke.log 2>&1

if grep -qE "Error creating WebGL context|BindToCurrentSequence failed|GL_VENDOR = Disabled" /workspace/logs/smoke.log; then
  echo "GAGAL: WebGL masih Disabled. Stop Pod sebelum kredit habis."
  exit 1
fi

echo "LOLOS: Smoke test WebGL berhasil."
