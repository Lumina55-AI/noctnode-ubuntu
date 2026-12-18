FROM ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r2

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      build-essential cmake pkg-config git openssh-client curl rsync tmux nano unzip \
 && rm -rf /var/lib/apt/lists/*

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-ubuntu"
