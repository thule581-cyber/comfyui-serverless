# ComfyUI RunPod Serverless worker for Haruka image generation.
# Based on the official runpod/worker-comfyui base image (no models baked in).
# Models are read from the attached RunPod network volume "haruka-lora".
# Volume layout (built on Pods, volume mounted at /workspace there):
#   /models/animagine-xl-4.0.safetensors   (checkpoint, flat under models/)
#   /output/*.safetensors                  (trained LoRAs)
#   /ComfyUI/models/...                    (Pod-side ComfyUI, with absolute
#                                           symlinks back into /workspace/...)
# Serverless mounts the volume at /runpod-volume, so haruka-start.sh first
# symlinks /workspace -> /runpod-volume to keep those absolute links valid,
# and extra_model_paths.yaml registers every candidate root.
FROM runpod/worker-comfyui:5.10.0-base

LABEL org.opencontainers.image.source=https://github.com/thule581-cyber/comfyui-serverless

COPY extra_model_paths.yaml /comfyui/extra_model_paths.yaml
COPY haruka-start.sh /haruka-start.sh
RUN chmod +x /haruka-start.sh

CMD ["/haruka-start.sh"]
