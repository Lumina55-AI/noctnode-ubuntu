FROM ubuntu:22.04

ENV LANG=C.UTF-8

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      ca-certificates sudo git curl wget openssh-server vim nano tmux less jq htop file unzip procps iproute2 bind9-dnsutils iputils-ping \
      build-essential cmake pkg-config rsync \
      python3 python3-venv python3-pip python-is-python3 \
 && rm -f /etc/ssh/ssh_host_* \
 && rm -rf /var/lib/apt/lists/* \
 && printf '[externally-managed]\nError=Create a virtual environment in your project directory: python -m venv .venv\n' > /usr/lib/python3.10/EXTERNALLY-MANAGED \
 && python --version && g++ --version >/dev/null && test -r /etc/skel/.bashrc

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-ubuntu"
