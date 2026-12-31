#!/bin/sh
# Builds the programs that need nothing else, from Linux or WSL:
# dist/cat_cursor.exe for Windows and dist/cat_cursor-linux for Linux.
# Needs `blood`, and Zig as the linker: `pip install ziglang`, or `zig` itself.
set -eu
cd "$(dirname "$0")"
if command -v zig >/dev/null; then zig=zig; else zig="python3 -m ziglang"; fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export work zig
mkdir -p dist

# compile BLOOD_TARGET CLANG_TARGET: leaves the objects in $work/CLANG_TARGET.
# x86-64-v2 runs on any 64-bit PC since about 2009.
compile() {
    blood build --release --emit ir --target "$1" -o "$work/ir-$2"
    mkdir "$work/$2"
    ls "$work/ir-$2" | grep '\.ll$' | target=$2 xargs -P "$(nproc)" -I{} sh -c \
        '$zig clang -target $target -O3 -march=x86-64-v2 -ffp-contract=off -ffunction-sections -Wno-override-module -c "$work/ir-$target/{}" -o "$work/$target/{}.o"'
}

compile windows-x64 x86_64-pc-windows-msvc
# Microsoft's own library defines this mark of floating-point code; Zig's does not.
echo 'int _fltused = 0x9875;' > "$work/fltused.c"
$zig cc -target x86_64-windows-gnu "$work"/x86_64-pc-windows-msvc/*.o "$work/fltused.c" windows/cat_cursor.rc \
    -luser32 -lwinmm -lgdi32 -lshcore -lbcrypt -lws2_32 -lapi-ms-win-core-synch-l1-2-0 \
    -Wl,--subsystem,windows -Wl,--stack,8388608 -Wl,--gc-sections -s -o dist/cat_cursor.exe
rm -f dist/cat_cursor.pdb

# Linked with musl, the Linux program holds everything and runs on any distribution.
compile x86_64-unknown-linux-musl x86_64-unknown-linux-musl
$zig cc -target x86_64-linux-musl -static "$work"/x86_64-unknown-linux-musl/*.o -Wl,--gc-sections -s -o dist/cat_cursor-linux
ls -l dist
