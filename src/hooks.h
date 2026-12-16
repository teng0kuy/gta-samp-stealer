#ifndef SAMP_STEALER_HOOKS_H
#define SAMP_STEALER_HOOKS_H

#include <windows.h>

/* Patch a 6-byte `64 A1 00 00 00 00` (mov eax, fs:[0]) instruction at addr
 * with `68 <stub> C3` (push stub; ret). back_store receives addr + 6. */
int install_hook6(DWORD addr, DWORD stub_addr, DWORD *back_store);

extern void close_hook_stub(void);
extern void chat_hook_stub(void);
extern DWORD close_hook_back;
extern DWORD chat_hook_back;

#endif
