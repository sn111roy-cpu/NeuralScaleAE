#pragma once

#include "AEConfig.h"
#include "entry.h"
#include "AE_Effect.h"
#include "AE_EffectCB.h"
#include "AE_Macros.h"
#include "Param_Utils.h"

#ifdef AE_OS_WIN
#include <Windows.h>
#include <wincodec.h>
#include <objbase.h>
#endif

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <string>
#include <vector>

#define NSO_MAJOR_VERSION 1
#define NSO_MINOR_VERSION 1
#define NSO_BUG_VERSION   0
#define NSO_STAGE_VERSION PF_Stage_DEVELOP
#define NSO_BUILD_VERSION 1

#define NSO_NAME "JACK Neural OpenGPU"
#define NSO_MATCH_NAME "JACK.NeuralOpenGPU"
#define NSO_CATEGORY "JACK AI"

enum OpenMode {
    OM_SUPER_RES = 1,
    OM_FAST_UPSCALE,
    OM_FRAME_INTERP,
    OM_NEURAL_AA,
    OM_SMART_COLOR,
    OM_NEURAL_RENDER,
    OM_DENOISE,
    OM_DEBLUR
};

enum OpenParams {
    OP_INPUT = 0,
    OP_PRESET,
    OP_MODE,
    OP_SCALE,
    OP_STRENGTH,
    OP_SOURCE_FPS,
    OP_GRADE_STRENGTH,
    OP_EXPOSURE,
    OP_CONTRAST,
    OP_SATURATION,
    OP_TEMPERATURE,
    OP_TINT,
    OP_VIBRANCE,
    OP_HIGHLIGHTS,
    OP_SHADOWS,
    OP_SKIN_PROTECT,
    OP_NUM_PARAMS
};

enum OpenDiskIds {
    OD_PRESET = 1,
    OD_MODE,
    OD_SCALE,
    OD_STRENGTH,
    OD_SOURCE_FPS,
    OD_GRADE_STRENGTH,
    OD_EXPOSURE,
    OD_CONTRAST,
    OD_SATURATION,
    OD_TEMPERATURE,
    OD_TINT,
    OD_VIBRANCE,
    OD_HIGHLIGHTS,
    OD_SHADOWS,
    OD_SKIN_PROTECT
};

extern "C" {
DllExport PF_Err EffectMain(PF_Cmd cmd,
                            PF_InData* in_data,
                            PF_OutData* out_data,
                            PF_ParamDef* params[],
                            PF_LayerDef* output,
                            void* extra);
}
