#include "AEConfig.h"
#include "AE_EffectVers.h"

#ifndef AE_OS_WIN
#include <AE_General.r>
#endif

resource 'PiPL' (16000) {
    {
        Kind { AEEffect },
        Name { "NeuralScale Open GPU" },
        Category { "NeuralScale" },
#ifdef AE_OS_WIN
    #if defined(AE_PROC_INTELx64)
        CodeWin64X86 { "EffectMain" },
    #elif defined(AE_PROC_ARM64)
        CodeWinARM64 { "EffectMain" },
    #endif
#elif defined(AE_OS_MAC)
        CodeMacIntel64 { "EffectMain" },
        CodeMacARM64 { "EffectMain" },
#endif
        AE_PiPL_Version { 2, 0 },
        AE_Effect_Spec_Version { PF_PLUG_IN_VERSION, PF_PLUG_IN_SUBVERS },
        AE_Effect_Version { 262145 },
        AE_Effect_Info_Flags { 0 },
        AE_Effect_Global_OutFlags { 0x01000200 },
        AE_Effect_Global_OutFlags_2 { 0x00000000 },
        AE_Effect_Match_Name { "NeuralScale.OpenGPU" },
        AE_Reserved_Info { 8 },
        AE_Effect_Support_URL { "https://github.com/sn111roy-cpu/NeuralScaleAE" }
    }
};
