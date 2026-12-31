#!/bin/sh
# Builds dist/cat_cursor.exe, a Windows program that needs nothing else, from Linux or WSL.
# Needs `blood`, and Zig as the Windows linker: `pip install ziglang`, or `zig` itself.
set -eu
cd "$(dirname "$0")"
if command -v zig >/dev/null; then zig=zig; else zig="python3 -m ziglang"; fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export work zig

blood build --release --emit ir --target windows-x64 -o "$work/ir"
# x86-64-v2 runs on any 64-bit computer since about 2009.
ls "$work/ir" | grep '\.ll$' | xargs -P "$(nproc)" -I{} sh -c \
    '$zig clang -target x86_64-pc-windows-msvc -O3 -march=x86-64-v2 -ffp-contract=off -ffunction-sections -Wno-override-module -c "$work/ir/{}" -o "$work/{}.obj"'
# Microsoft's own library defines this mark of floating-point code; Zig's does not.
echo 'int _fltused = 0x9875;' > "$work/fltused.c"
mkdir -p dist
$zig cc -target x86_64-windows-gnu "$work"/*.obj "$work/fltused.c" windows/cat_cursor.rc \
    -luser32 -lwinmm -lbcrypt -lws2_32 -lapi-ms-win-core-synch-l1-2-0 \
    -Wl,--subsystem,windows -Wl,--stack,8388608 -Wl,--gc-sections -s -o dist/cat_cursor.exe
rm -f dist/cat_cursor.pdb
ls -l dist/cat_cursor.exe
