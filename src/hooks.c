#include "hooks.h"
#include "util.h"

#include <string.h>

int install_hook6(DWORD addr, DWORD stub_addr, DWORD *back_store) {
    static const BYTE expected[6] = { 0x64, 0xA1, 0x00, 0x00, 0x00, 0x00 };
    BYTE patch[6];
    DWORD old_prot = 0;
    BYTE *p;

    if (!addr || !stub_addr) return 0;
    p = (BYTE *)addr;
    if (!is_readable(p, 6)) return 0;
    if (memcmp(p, expected, 6) != 0) return 0;

    if (!VirtualProtect(p, 6, PAGE_EXECUTE_READWRITE, &old_prot)) return 0;

    patch[0] = 0x68; /* push imm32 */
    patch[1] = (BYTE)(stub_addr & 0xFF);
    patch[2] = (BYTE)((stub_addr >> 8) & 0xFF);
    patch[3] = (BYTE)((stub_addr >> 16) & 0xFF);
    patch[4] = (BYTE)((stub_addr >> 24) & 0xFF);
    patch[5] = 0xC3; /* ret */

    memcpy(p, patch, 6);
    if (back_store) *back_store = addr + 6;

    FlushInstructionCache(GetCurrentProcess(), p, 6);
    VirtualProtect(p, 6, old_prot, &old_prot);
    return 1;
}
