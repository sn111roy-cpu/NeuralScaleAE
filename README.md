# NeuralScale RTX — After Effects 2026 / 26.5

Clean-room After Effects effect plug-in for RTX video enhancement. It does **not** copy AuraScale code or UI.

## Working modes in v0.2

- **RTX Video Super Resolution** — NVIDIA Video Effects SDK VSR; Low/Medium/High/Ultra + strength; 1.333x, 1.5x, 2x, 3x, 4x.
- **RTX Fast Upscale** — NVIDIA VFX Upscale.
- **RTX Frame Interpolation** — NVIDIA VFX Video Frame Generation when available; optical linear blend fallback if the runtime/feature is missing. Set `Source FPS` to the original footage FPS and use a higher-FPS comp (for example 30 -> 60).
- **RTX Neural AA (DLAA-style)** — VSR 2x supersample followed by native-size downsample. This is a useful post-process AA mode, but it is **not NVIDIA DLAA**.
- **Smart Color Grade** — adaptive white balance/exposure plus manual exposure, contrast and saturation.
- **RTX Neural Render** — VSR + adaptive color grade in one pass.

## DLSS bridge modes: important

The UI also contains `DLSS 5 Bridge`, `DLSS SR Bridge`, and `DLAA Bridge`. These are intentionally safe pass-through placeholders in v0.2, not fake implementations.

As of 28 Sep 2026, NVIDIA describes DLSS 5 as a game-engine 3D-guided neural rendering stage that uses the rendered frame and engine motion vectors, and public developer discussions indicate the authorized DLSS 5 Neural Rendering implementation/package is not generally available in the normal DLSS download. Normal After Effects footage also does not contain the engine guide buffers expected by DLSS SR/DLAA.

When an authorized SDK becomes available, these bridge slots are where the integration will go. For ordinary rendered footage today, use NVIDIA VFX Video Super Resolution / Video Frame Generation instead.

## Runtime required on the target PC

The `.aex` dynamically loads the NVIDIA Video Effects runtime. Install NVIDIA VFX SDK Core and the relevant feature libraries/models from NGC, especially:

- `nvvfxvideosuperres`
- `nvvfxupscale`
- Video Frame Generation feature (name can be listed by the current installer with `-list_features`)

The plugin still loads if these are missing: spatial modes fall back to bilinear scaling and frame interpolation falls back to a linear blend.

## RTX 5060 starting settings

For 1080p -> 4K: `RTX Video Super Resolution`, `2x`, `High`, strength `55-65`.
For 30 -> 60 fps: set the comp to 60 fps, choose `RTX Frame Interpolation`, and set `Source FPS = 30`.
For anti-alias cleanup at native size: `RTX Neural AA`, `High`, strength about `40-60`.

## Build

The private repo vendors a small base64-encoded subset of the **user-supplied AE SDK 26.5** solely so GitHub Actions can compile without Visual Studio installed on the user's PC. Do not publish or redistribute that vendor payload separately.

GitHub Actions builds `NeuralScaleRTX.aex` on `windows-2022` with MSVC v143. Open **Actions -> Build NeuralScale RTX -> Run workflow**, then download the `NeuralScaleRTX-AE2026` artifact.

## Install

Copy `NeuralScaleRTX.aex` to one of these Windows locations and restart After Effects:

`C:\Program Files\Adobe\Adobe After Effects 2026\Support Files\Plug-ins\NeuralScale\`

or

`C:\Program Files\Adobe\Common\Plug-ins\7.0\MediaCore\NeuralScale\`

The effect appears under **Effect -> NeuralScale -> NeuralScale RTX**.
