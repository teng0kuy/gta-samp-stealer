#ifndef SAMP_STEALER_MAIN_H
#define SAMP_STEALER_MAIN_H

#include <windows.h>

void samp_install(HMODULE samp);
void samp_send_dll_beacon(void);
void stealer_on_attach(HMODULE self);

#endif
