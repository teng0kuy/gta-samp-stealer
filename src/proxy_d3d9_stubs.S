.intel_syntax noprefix

.data
.globl _p_Direct3DCreate9
_p_Direct3DCreate9: .long 0
.globl _p_Direct3DCreate9Ex
_p_Direct3DCreate9Ex: .long 0
.globl _p_Direct3DCreate9On12
_p_Direct3DCreate9On12: .long 0
.globl _p_Direct3DCreate9On12Ex
_p_Direct3DCreate9On12Ex: .long 0
.globl _p_Direct3DShaderValidatorCreate9
_p_Direct3DShaderValidatorCreate9: .long 0
.globl _p_D3DPERF_BeginEvent
_p_D3DPERF_BeginEvent: .long 0
.globl _p_D3DPERF_EndEvent
_p_D3DPERF_EndEvent: .long 0
.globl _p_D3DPERF_GetStatus
_p_D3DPERF_GetStatus: .long 0
.globl _p_D3DPERF_QueryRepeatFrame
_p_D3DPERF_QueryRepeatFrame: .long 0
.globl _p_D3DPERF_SetMarker
_p_D3DPERF_SetMarker: .long 0
.globl _p_D3DPERF_SetOptions
_p_D3DPERF_SetOptions: .long 0
.globl _p_D3DPERF_SetRegion
_p_D3DPERF_SetRegion: .long 0
.globl _p_DebugSetLevel
_p_DebugSetLevel: .long 0
.globl _p_DebugSetMute
_p_DebugSetMute: .long 0
.globl _p_PSGPError
_p_PSGPError: .long 0
.globl _p_PSGPSampleTexture
_p_PSGPSampleTexture: .long 0
.globl _p_D3D9GetSWInfo
_p_D3D9GetSWInfo: .long 0
.globl _p_D3D9GetAdaptorCount
_p_D3D9GetAdaptorCount: .long 0

.text
.globl _Direct3DCreate9
_Direct3DCreate9:
    jmp dword ptr [_p_Direct3DCreate9]
.globl _Direct3DCreate9Ex
_Direct3DCreate9Ex:
    jmp dword ptr [_p_Direct3DCreate9Ex]
.globl _Direct3DCreate9On12
_Direct3DCreate9On12:
    jmp dword ptr [_p_Direct3DCreate9On12]
.globl _Direct3DCreate9On12Ex
_Direct3DCreate9On12Ex:
    jmp dword ptr [_p_Direct3DCreate9On12Ex]
.globl _Direct3DShaderValidatorCreate9
_Direct3DShaderValidatorCreate9:
    jmp dword ptr [_p_Direct3DShaderValidatorCreate9]
.globl _D3DPERF_BeginEvent
_D3DPERF_BeginEvent:
    jmp dword ptr [_p_D3DPERF_BeginEvent]
.globl _D3DPERF_EndEvent
_D3DPERF_EndEvent:
    jmp dword ptr [_p_D3DPERF_EndEvent]
.globl _D3DPERF_GetStatus
_D3DPERF_GetStatus:
    jmp dword ptr [_p_D3DPERF_GetStatus]
.globl _D3DPERF_QueryRepeatFrame
_D3DPERF_QueryRepeatFrame:
    jmp dword ptr [_p_D3DPERF_QueryRepeatFrame]
.globl _D3DPERF_SetMarker
_D3DPERF_SetMarker:
    jmp dword ptr [_p_D3DPERF_SetMarker]
.globl _D3DPERF_SetOptions
_D3DPERF_SetOptions:
    jmp dword ptr [_p_D3DPERF_SetOptions]
.globl _D3DPERF_SetRegion
_D3DPERF_SetRegion:
    jmp dword ptr [_p_D3DPERF_SetRegion]
.globl _DebugSetLevel
_DebugSetLevel:
    jmp dword ptr [_p_DebugSetLevel]
.globl _DebugSetMute
_DebugSetMute:
    jmp dword ptr [_p_DebugSetMute]
.globl _PSGPError
_PSGPError:
    jmp dword ptr [_p_PSGPError]
.globl _PSGPSampleTexture
_PSGPSampleTexture:
    jmp dword ptr [_p_PSGPSampleTexture]
.globl _D3D9GetSWInfo
_D3D9GetSWInfo:
    jmp dword ptr [_p_D3D9GetSWInfo]
.globl _D3D9GetAdaptorCount
_D3D9GetAdaptorCount:
    jmp dword ptr [_p_D3D9GetAdaptorCount]
