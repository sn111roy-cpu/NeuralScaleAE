#pragma once

#include "AEConfig.h"
#include "entry.h"
#include "AE_Effect.h"
#include "AE_EffectCB.h"
#include "AE_Macros.h"
#include "Param_Utils.h"

#ifdef AE_OS_WIN
#include <Windows.h>
#endif

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <string>
#include <vector>

#include "nvCVImage.h"
#include "nvVideoEffects.h"

#define NS_MAJOR_VERSION 0
#define NS_MINOR_VERSION 3
#define NS_BUG_VERSION   0
#define NS_STAGE_VERSION PF_Stage_DEVELOP
#define NS_BUILD_VERSION 1

#define NS_NAME "NeuralScale RTX"
#define NS_MATCH_NAME "OpenAI.NeuralScaleRTX"
#define NS_CATEGORY "NeuralScale"

#ifndef NVVFX_FX_VIDEO_FRAME_GENERATION
#define NVVFX_FX_VIDEO_FRAME_GENERATION "VideoFrameGeneration"
#endif
#ifndef NVVFX_FX_TRUE_HDR
#define NVVFX_FX_TRUE_HDR "TrueHDR"
#endif
#ifndef NVVFX_INPUT_WIDTH
#define NVVFX_INPUT_WIDTH "InputWidth"
#endif
#ifndef NVVFX_INPUT_HEIGHT
#define NVVFX_INPUT_HEIGHT "InputHeight"
#endif
#ifndef NVVFX_INPUT_IMAGE_1
#define NVVFX_INPUT_IMAGE_1 "SrcImage1"
#endif

#define NS_VFG_FRAME_MULTIPLIER "FrameMultiplier"
#define NS_VFG_FRAME_INDEX "FrameIndex"
#define NS_VFG_TIMESTEP "Timestep"
#define NS_VFG_SHOT_CHANGE "ShotChange"
#define NS_VFG_AUTO_SHOT_CHANGE "AutomaticShotChangeDetectionEnabled"

enum NeuralMode {
    MODE_VSR = 1,
    MODE_UPSCALE,
    MODE_FRAME_INTERP,
    MODE_NEURAL_AA,
    MODE_SMART_COLOR,
    MODE_NEURAL_RENDER,
    MODE_DENOISE,
    MODE_DEBLUR,
    MODE_DLSS5_BRIDGE,
    MODE_DLSS_SR_BRIDGE,
    MODE_DLAA_BRIDGE
};

enum Params {
    P_INPUT = 0,
    P_PRESET,
    P_MODE,
    P_SCALE,
    P_QUALITY,
    P_STRENGTH,
    P_SOURCE_FPS,
    P_FRAME_MODEL,
    P_GRADE_STRENGTH,
    P_EXPOSURE,
    P_CONTRAST,
    P_SATURATION,
    P_NUM_PARAMS
};

enum DiskIds {
    D_PRESET = 1,
    D_MODE,
    D_SCALE,
    D_QUALITY,
    D_STRENGTH,
    D_SOURCE_FPS,
    D_FRAME_MODEL,
    D_GRADE_STRENGTH,
    D_EXPOSURE,
    D_CONTRAST,
    D_SATURATION
};

extern "C" {
DllExport PF_Err EffectMain(PF_Cmd cmd,
                            PF_InData* in_data,
                            PF_OutData* out_data,
                            PF_ParamDef* params[],
                            PF_LayerDef* output,
                            void* extra);
}
