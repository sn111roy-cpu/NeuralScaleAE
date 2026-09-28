# NeuralScale Open GPU v0.4 — No NGC Required

This is the no-NGC build for After Effects 2026. It does not use NVIDIA Maxine/VFX SDK, CUDA SDK, PyTorch, or proprietary DLSS libraries.

## AI engines

- Real-ESRGAN ncnn Vulkan for AI super-resolution/restoration.
- RIFE ncnn Vulkan for 2x midpoint frame interpolation.
- Built-in adaptive color/exposure grading.
- Vulkan GPU acceleration works with NVIDIA/AMD/Intel GPUs supported by the bundled tools; an up-to-date GPU driver is required.

## Modes

1. AI Super Resolution
2. Fast AI Upscale
3. AI Frame Interpolation
4. Neural AA
5. Smart Color Grade
6. AI Neural Render
7. AI Denoise
8. AI Deblur

Presets: Realistic, Cinematic, Skin Detail, Environment Detail, Clean 4K.

## Important naming note

This build is not NVIDIA DLSS 5, DLSS Super Resolution, DLAA, or NVIDIA VFX. Those are NVIDIA technologies with their own SDK/runtime requirements. NeuralScale Open GPU uses open-source alternatives so it can work without NGC.

## Install

Keep this directory structure together:

NeuralScale/
- NeuralScaleOpenGPU.aex
- tools/realesrgan/...
- tools/rife/...

Copy the whole NeuralScale folder to:

C:\Program Files\Adobe\Adobe After Effects 2026\Support Files\Plug-ins\

Restart After Effects, then use:

Effect -> NeuralScale -> NeuralScale Open GPU

## Starting settings for RTX 5060

1080p -> 4K:
- Preset: Realistic
- Mode: AI Super Resolution
- Scale: 2x
- AI Strength: 55-60

30 -> 60 fps:
- Composition FPS: 60
- Mode: AI Frame Interpolation
- Source FPS: 30

RIFE is used at midpoint frames. For non-2x timing, the current v0.4 build falls back to linear interpolation for non-midpoint phases.

## Performance note

v0.4 uses portable ncnn executables through temporary PNG frames. This removes NGC/runtime setup, but it is slower than an in-process GPU backend. A later build can move the models in-process.

## Third-party

Real-ESRGAN / Real-ESRGAN-ncnn-vulkan and RIFE / rife-ncnn-vulkan are separate open-source projects. Their license files are included in the package.
