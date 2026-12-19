#!/bin/sh
set -eu
cd "$(dirname "$0")"

ver=$(sed -n 's/^#define THEMEHOTEL_VERSION "\([^"]*\)".*/\1/p' c_port/os9/version.h)

case "${1:-ppc}" in
    pak)
        python3 tools/pack_os9_assets.py c_port/assets/themehotel.pak
        ;;
    host)
        if [ ! -f c_port/assets/themehotel.pak ]; then
            python3 tools/pack_os9_assets.py c_port/assets/themehotel.pak
        fi
        cmake -S . -B build/host -G Ninja
        cmake --build build/host
        ./build/host/themehotel_host_test c_port/assets/themehotel.pak
        ;;
    ppc)
        if [ ! -f c_port/assets/themehotel.pak ]; then
            python3 tools/pack_os9_assets.py c_port/assets/themehotel.pak
        fi
        . toolchain/find.sh
        tc=$RETRO68/powerpc-apple-macos/cmake/retroppc.toolchain.cmake
        cmake -S . -B build/ppc -G Ninja -DCMAKE_TOOLCHAIN_FILE="$tc"
        cmake --build build/ppc
        mkdir -p build/ppc/dist
        cp build/ppc/ThemeHotel.bin "build/ppc/dist/ThemeHotel-$ver.app.bin"
        python3 tools/binhex.py "build/ppc/dist/ThemeHotel-$ver.app.bin" "build/ppc/dist/ThemeHotel-$ver.hqx"
        python3 tools/binhex.py --compare "build/ppc/dist/ThemeHotel-$ver.hqx" "build/ppc/dist/ThemeHotel-$ver.app.bin"
        echo "Built self-contained build/ppc/dist/ThemeHotel-$ver.app.bin and .hqx"
        ;;
    *)
        echo "usage: $0 [pak|host|ppc]" >&2
        exit 2
        ;;
esac
