#!/usr/bin/env bash
# Rebuild in an empty work directory. Do not source plug-in code on a router.
set -euo pipefail
export LC_ALL=C
tools=$(cd "$(dirname "$0")" && pwd -P)
root=${tools%/*}
cache=${CACHE_DIR:-"$root/.cache"}
mkdir -p "$cache"
cache=$(cd "$cache" && pwd -P)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
while read -r hash path url;do
    src=$cache/$path
    mkdir -p "$(dirname "$src")" "$(dirname "$path")"
    if [[ ! -f $src ]]; then
        curl --retry 3 --proto '=https' --proto-redir '=https' -fLsS "$url" -o "$src.tmp"
        mv "$src.tmp" "$src"
    fi
    echo "$hash  $src" | sha256sum --check --quiet
    cp "$src" "$path"
done < "$tools/runtime.lock"
unpack() { tar --warning=no-unknown-keyword --no-same-owner -xzf "$@"; }
unpack apk-tools.apk sbin/apk.static
unpack keys.apk usr/share/apk/keys/
sbin/apk.static --keys-dir "$work/usr/share/apk/keys" verify *.apk */*.apk
for a in armv7 aarch64; do
    mkdir -p "$a/root" "$a-dev/root"
    for f in "$a"/*.apk;do
        unpack "$f" -C "$a/root" --exclude='.*' --exclude='etc' --exclude='var'
    done
    for f in "$a-dev"/*.apk; do unpack "$f" -C "$a-dev/root" --exclude='.*';done
    if [[ $a == armv7 ]]; then
        triple=arm-linux-musleabihf
        archflags="-march=armv7-a -mfpu=vfpv3-d16 -mfloat-abi=hard -mthumb"
    else
        triple=aarch64-linux-musl
        archflags=""
    fi
    CC=$triple-gcc
    command -v "$CC"
    if [[ $a == armv7 ]]; then
        # Keep curl enabled on smaller flash devices, with HTTP(S) and TLS.
        ( bash "$tools/build-curl.sh" "$a" "$triple" "$archflags" )
    fi
    bash "$tools/pack-core.sh" "$a"
    dev=$work/$a-dev/root/usr
    target=$root/nginx/runtime/$a
    mkdir -p "$target"
    "$CC" -std=c11 -Wall -Wextra -Werror -Os -static -no-pie -s $archflags \
        -ffunction-sections -fdata-sections -Wl,--gc-sections -I"$dev/include" \
        -o "$a/kc-web" "$tools/kc-web.c" "$dev/lib/liblzma.a" "$dev/lib/libz.a"
    install -m 755 "$a/kc-web" "$target/kc-web"
    install -m 644 "$a/release.xz" "$target/core.xz"
    (cd "$target"; sha256sum core.xz kc-web > SHA256SUMS)
done
