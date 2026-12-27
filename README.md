# comfyui-serverless

RunPod Serverless worker image for ComfyUI image generation (Haruka).
Thin layer over `runpod/worker-comfyui:5.10.0-base` that registers the
`haruka-lora` network volume's model folders (`/runpod-volume/ComfyUI/models`,
plus `/workspace/ComfyUI/models` for Pod-style mounts) in
`extra_model_paths.yaml`. No models are baked into the image; the checkpoint
(animagine-xl-4.0) and LoRAs (haruka_onee_v3, haruka_cface2) are read from the
volume at runtime.

Job input follows worker-comfyui: `{"input": {"workflow": { ... API format ... }}}`
and the output is `{"images": [{"filename": ..., "type": "base64", "data": ...}]}`.
