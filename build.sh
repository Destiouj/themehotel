#!/bin/sh
set -eu
cd "$(dirname "$0")"

ver=$(sed -n 's/^#define THEMEHOTEL_VERSION "\([^"]*\)".*/\1/p' c_port/os9/version.h)

case "${1:-ppc}" in
    pak)
        python3 tools/pack_os9_assets.py c_port/assets/themehotel.pak
        ;;
    host)
        python3 tools/pack_os9_assets.py c_port/assets/themehotel.pak
        cmake -S . -B build/host -G Ninja
        cmake --build build/host
        ./build/host/themehotel_host_test c_port/assets/themehotel.pak
        ;;
    ppc)
        python3 tools/pack_os9_assets.py c_port/assets/themehotel.pak
        . toolchain/find.sh
        tc=$RETRO68/powerpc-apple-macos/cmake/retroppc.toolchain.cmake
        cmake -S . -B build/ppc -G Ninja -DCMAKE_TOOLCHAIN_FILE="$tc"
        cmake --build build/ppc
        mkdir -p build/ppc/dist
        cp build/ppc/ThemeHotel.bin "build/ppc/dist/ThemeHotel-$ver.app.bin"
        python3 tools/binhex.py "build/ppc/dist/ThemeHotel-$ver.app.bin" "build/ppc/dist/ThemeHotel-$ver.hqx"
        python3 tools/binhex.py --compare "build/ppc/dist/ThemeHotel-$ver.hqx" "build/ppc/dist/ThemeHotel-$ver.app.bin"
        cp c_port/assets/themehotel.pak build/ppc/dist/themehotel.pak
        echo "Built build/ppc/dist/ThemeHotel-$ver.app.bin, .hqx, and themehotel.pak"
        ;;
    *)
        echo "usage: $0 [pak|host|ppc]" >&2
        exit 2
        ;;
esac
