.intel_syntax noprefix

.data
.globl _p_DirectInput8Create
_p_DirectInput8Create: .long 0
.globl _p_DllCanUnloadNow
_p_DllCanUnloadNow: .long 0
.globl _p_DllGetClassObject
_p_DllGetClassObject: .long 0
.globl _p_DllRegisterServer
_p_DllRegisterServer: .long 0
.globl _p_DllUnregisterServer
_p_DllUnregisterServer: .long 0
.globl _p_GetdfDIJoystick
_p_GetdfDIJoystick: .long 0

.text
.globl _DirectInput8Create
_DirectInput8Create:
    jmp dword ptr [_p_DirectInput8Create]
.globl _DllCanUnloadNow
_DllCanUnloadNow:
    jmp dword ptr [_p_DllCanUnloadNow]
.globl _DllGetClassObject
_DllGetClassObject:
    jmp dword ptr [_p_DllGetClassObject]
.globl _DllRegisterServer
_DllRegisterServer:
    jmp dword ptr [_p_DllRegisterServer]
.globl _DllUnregisterServer
_DllUnregisterServer:
    jmp dword ptr [_p_DllUnregisterServer]
.globl _GetdfDIJoystick
_GetdfDIJoystick:
    jmp dword ptr [_p_GetdfDIJoystick]
