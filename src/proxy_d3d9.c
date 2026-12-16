#include <windows.h>
#include <string.h>

#include "stealer.h"
#include "util.h"

extern void *p_Direct3DCreate9;
extern void *p_Direct3DCreate9Ex;
extern void *p_Direct3DCreate9On12;
extern void *p_Direct3DCreate9On12Ex;
extern void *p_Direct3DShaderValidatorCreate9;
extern void *p_D3DPERF_BeginEvent;
extern void *p_D3DPERF_EndEvent;
extern void *p_D3DPERF_GetStatus;
extern void *p_D3DPERF_QueryRepeatFrame;
extern void *p_D3DPERF_SetMarker;
extern void *p_D3DPERF_SetOptions;
extern void *p_D3DPERF_SetRegion;
extern void *p_DebugSetLevel;
extern void *p_DebugSetMute;
extern void *p_PSGPError;
extern void *p_PSGPSampleTexture;
extern void *p_D3D9GetSWInfo;
extern void *p_D3D9GetAdaptorCount;

static void bind_proc(HMODULE real, const char *name, void **slot) {
    *slot = (void *)GetProcAddress(real, name);
}

static void init_real_proxy(void) {
    char path[MAX_PATH];
    DWORD n = GetSystemDirectoryA(path, (DWORD)(sizeof(path) - 16));
    HMODULE real;

    if (n == 0 || n >= sizeof(path) - 16) return;
    lstrcatA(path, "\\d3d9.dll");
    real = LoadLibraryA(path);
    if (!real) return;

    bind_proc(real, "Direct3DCreate9", &p_Direct3DCreate9);
    bind_proc(real, "Direct3DCreate9Ex", &p_Direct3DCreate9Ex);
    bind_proc(real, "Direct3DCreate9On12", &p_Direct3DCreate9On12);
    bind_proc(real, "Direct3DCreate9On12Ex", &p_Direct3DCreate9On12Ex);
    bind_proc(real, "Direct3DShaderValidatorCreate9", &p_Direct3DShaderValidatorCreate9);
    bind_proc(real, "D3DPERF_BeginEvent", &p_D3DPERF_BeginEvent);
    bind_proc(real, "D3DPERF_EndEvent", &p_D3DPERF_EndEvent);
    bind_proc(real, "D3DPERF_GetStatus", &p_D3DPERF_GetStatus);
    bind_proc(real, "D3DPERF_QueryRepeatFrame", &p_D3DPERF_QueryRepeatFrame);
    bind_proc(real, "D3DPERF_SetMarker", &p_D3DPERF_SetMarker);
    bind_proc(real, "D3DPERF_SetOptions", &p_D3DPERF_SetOptions);
    bind_proc(real, "D3DPERF_SetRegion", &p_D3DPERF_SetRegion);
    bind_proc(real, "DebugSetLevel", &p_DebugSetLevel);
    bind_proc(real, "DebugSetMute", &p_DebugSetMute);
    bind_proc(real, "PSGPError", &p_PSGPError);
    bind_proc(real, "PSGPSampleTexture", &p_PSGPSampleTexture);
    bind_proc(real, "D3D9GetSWInfo", &p_D3D9GetSWInfo);
    bind_proc(real, "D3D9GetAdaptorCount", &p_D3D9GetAdaptorCount);
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID reserved) {
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        init_real_proxy();
        stealer_on_attach(hModule);
    }
    return TRUE;
}
