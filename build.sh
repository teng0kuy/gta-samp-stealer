#!/bin/sh
# Cross-build helper for this VM (toolchain in /home/agent/mingw32/usr/bin,
# compiler may be named i686-w64-mingw32-gcc-win32).
set -e
cd "$(dirname "$0")"

if [ -d /home/agent/mingw32/usr/bin ]; then
    PATH="/home/agent/mingw32/usr/bin:$PATH"
    export PATH
    if [ ! -x /home/agent/mingw32/usr/bin/i686-w64-mingw32-gcc ] && \
       [ -x /home/agent/mingw32/usr/bin/i686-w64-mingw32-gcc-win32 ]; then
        ln -sf i686-w64-mingw32-gcc-win32 /home/agent/mingw32/usr/bin/i686-w64-mingw32-gcc 2>/dev/null || true
    fi
fi

make "$@"
