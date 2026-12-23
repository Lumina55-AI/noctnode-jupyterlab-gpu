FROM ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r4

RUN pip install --break-system-packages --no-cache-dir --root-user-action=ignore \
      jupyterlab==4.7.0 pandas==3.1.2 matplotlib==3.11.2 \
 && test -f /usr/lib/python3.12/EXTERNALLY-MANAGED \
 && pip check

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-jupyterlab-gpu"
