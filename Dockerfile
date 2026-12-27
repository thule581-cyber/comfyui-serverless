# ComfyUI RunPod Serverless worker for Haruka image generation.
# Based on the official runpod/worker-comfyui base image (no models baked in).
# Models (animagine-xl-4.0 + LoRAs) are read from the attached RunPod network
# volume "haruka-lora": on Pods it appears as /workspace/ComfyUI/models, on
# Serverless workers the same volume root is mounted at /runpod-volume, so the
# models live under /runpod-volume/ComfyUI/models. extra_model_paths.yaml
# registers all candidate roots so the same workflows keep working.
FROM runpod/worker-comfyui:5.11.0-base

LABEL org.opencontainers.image.source=https://github.com/thule581-cyber/comfyui-serverless

COPY extra_model_paths.yaml /comfyui/extra_model_paths.yaml
