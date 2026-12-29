#!/bin/bash
# Сборка LuaJIT DLL (x64 и x86) в CI/CD (GitHub Actions)
set -euo pipefail

REF="${LUAJIT_REF:-v2.1}"   # ветка или полный хэш коммита
SRC=work/src
OUT=dist
COUNT=5                     # сколько коммитов показывать

rm -rf work "$OUT"
git init -q work
git -C work fetch -q --depth "$COUNT" https://github.com/LuaJIT/LuaJIT.git "$REF"
git -C work checkout -q FETCH_HEAD

HASH=$(git -C work rev-parse --short=7 HEAD)

build() {  # arch, префикс тулчейна, host-компилятор
    echo "=== Сборка $1 ==="
    make -C "$SRC" clean
    make -C "$SRC" -j"$(nproc)" HOST_CC="$3" CROSS="$2" TARGET_SYS=Windows \
        BUILDMODE=dynamic LDFLAGS="-static -static-libgcc"
    mkdir -p "$OUT/$1"
    cp "$SRC/lua51.dll" "$OUT/$1/"
}

build x64 x86_64-w64-mingw32- "gcc"
build x86 i686-w64-mingw32-   "gcc -m32"

cat > "$OUT/build_info.txt" <<EOF
Build date (UTC): $(date -u '+%F %T')
Ref:              $REF

Последние коммиты LuaJIT:
$(git -C work log -"$COUNT" --abbrev=7 --date=format:'%d.%m.%Y' --format='%h  %cd  %s')
EOF

{
    echo "### Последние коммиты LuaJIT"
    git -C work log -"$COUNT" --abbrev=7 --date=format:'%d.%m.%Y' \
        --format='- [`%h`](https://github.com/LuaJIT/LuaJIT/commit/%H) %cd: %s'
} > release_notes.md

ZIP="LuaJIT_$(date -u +%F).zip"
rm -f "$ZIP"
(cd "$OUT" && zip -qr "../$ZIP" .)
echo "Готово: $ZIP"
