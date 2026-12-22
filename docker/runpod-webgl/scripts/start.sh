#!/usr/bin/env bash
set -euo pipefail

mkdir -p /workspace/out /workspace/logs /tmp/xdg
chmod 1777 /tmp/xdg

if [ -f /usr/share/vulkan/icd.d/nvidia_icd.json ]; then
  export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/nvidia_icd.json
fi

echo "=== GPU & Vulkan Check ==="
nvidia-smi --query-gpu=name,driver_version,memory.free --format=csv,noheader || true
vulkaninfo --summary 2>/dev/null | head -n 25 || true

nohup python3 -m http.server 8888 --directory /workspace/out --bind 0.0.0.0 > /workspace/logs/http8888.log 2>&1 &
exec sleep infinity
