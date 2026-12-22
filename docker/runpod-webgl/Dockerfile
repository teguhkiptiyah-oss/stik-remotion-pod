FROM nvidia/cuda:12.6.3-cudnn-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV NVIDIA_VISIBLE_DEVICES=all
ENV NVIDIA_DRIVER_CAPABILITIES=compute,utility,video,graphics
ENV XDG_RUNTIME_DIR=/tmp/xdg

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git unzip jq \
    ffmpeg \
    mesa-vulkan-drivers vulkan-tools libvulkan1 libegl1 libgles2 libgbm1 \
    libnss3 libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2 libxkbcommon0 \
    libxcomposite1 libxdamage1 libxfixes3 libxrandr2 libpango-1.0-0 libcairo2 libasound2 \
    python3 python3-pip \
    && curl -fsSL https://rclone.org/install.sh | bash \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /workspace/out /workspace/logs /workspace/scripts /tmp/xdg \
    && chmod 1777 /tmp/xdg

WORKDIR /workspace
COPY scripts/ /workspace/scripts/
RUN chmod +x /workspace/scripts/*.sh

EXPOSE 8888 19123
CMD ["/workspace/scripts/start.sh"]
