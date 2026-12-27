#!/usr/bin/env bash
# The haruka-lora volume was built on Pods, where it is mounted at /workspace,
# and the Pod-side ComfyUI reaches models through ABSOLUTE symlinks such as
#   /workspace/ComfyUI/models/checkpoints/animagine-... -> /workspace/models/animagine-...
# Serverless workers mount the same volume at /runpod-volume instead, which
# breaks those absolute targets. Recreate the Pod view before starting:
if [ -d /runpod-volume ]; then
    if [ -d /workspace ] && [ -z "$(ls -A /workspace 2>/dev/null)" ]; then
        rmdir /workspace 2>/dev/null || true
    fi
    if [ ! -e /workspace ]; then
        ln -s /runpod-volume /workspace
    fi
fi
exec /start.sh
