# Cross-build for 32-bit Windows (GTA:SA / SA-MP).
# Needs i686-w64-mingw32 toolchain, e.g. Debian packages:
#   gcc-mingw-w64-i686-win32 gcc-mingw-w64-i686-win32-runtime
#   gcc-mingw-w64-base binutils-mingw-w64-i686 mingw-w64-i686-dev mingw-w64-common
# On this machine the toolchain lives in /home/agent/mingw32/usr/bin and the
# compiler binary is named i686-w64-mingw32-gcc-win32.

CROSS ?= i686-w64-mingw32-
CC    := $(CROSS)gcc
WINDRES := $(CROSS)windres

CFLAGS := -O2 -Wall -Wextra -Wno-unused-parameter -Wno-unused-variable \
          -fno-strict-aliasing -mstackrealign \
          -D_WIN32_WINNT=0x0501 -DWINVER=0x0501 \
          -D__USE_MINGW_ANSI_STDIO=1
LDFLAGS := -shared -static-libgcc -Wl,--subsystem,windows
LIBS := -lwinhttp

BUILD := build
DIST  := dist

COMMON_C := src/util.c src/telegram.c src/samp.c src/hooks.c src/stealer_main.c
COMMON_S := src/hooks_asm.S
COMMON_OBJ := $(patsubst src/%.c,$(BUILD)/%.o,$(COMMON_C)) $(patsubst src/%.S,$(BUILD)/%.o,$(COMMON_S))

D3D9_OBJ := $(BUILD)/proxy_d3d9.o $(BUILD)/proxy_d3d9_stubs.o
DINPUT8_OBJ := $(BUILD)/proxy_dinput8.o $(BUILD)/proxy_dinput8_stubs.o

.PHONY: all clean d3d9 dinput8

all: d3d9 dinput8

d3d9: $(DIST)/d3d9.dll
dinput8: $(DIST)/dinput8.dll

$(BUILD) $(DIST):
	mkdir -p $@

$(BUILD)/%.o: src/%.c | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD)/%.o: src/%.S | $(BUILD)
	$(CC) $(CFLAGS) -c $< -o $@

$(DIST)/d3d9.dll: $(COMMON_OBJ) $(D3D9_OBJ) src/proxy_d3d9.def | $(DIST)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(COMMON_OBJ) $(D3D9_OBJ) src/proxy_d3d9.def $(LIBS) -Wl,--out-implib,$(BUILD)/libd3d9_proxy.a

$(DIST)/dinput8.dll: $(COMMON_OBJ) $(DINPUT8_OBJ) src/proxy_dinput8.def | $(DIST)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(COMMON_OBJ) $(DINPUT8_OBJ) src/proxy_dinput8.def $(LIBS) -Wl,--out-implib,$(BUILD)/libdinput8_proxy.a

clean:
	rm -rf $(BUILD) $(DIST)
