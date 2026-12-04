#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${OUT_DIR:-${ROOT_DIR}/out}"
DEFCONFIG="${DEFCONFIG:-realme_c21_defconfig}"
JOBS="${JOBS:-$(nproc)}"

export ARCH=arm64
export SUBARCH=arm64

MAKE_ARGS=(
    -C "${ROOT_DIR}"
    O="${OUT_DIR}"
    ARCH=arm64
    LLVM=1
    LLVM_IAS=1
    CROSS_COMPILE=aarch64-linux-gnu-
    HOSTCFLAGS="-fcommon"
    KCFLAGS="-Wno-strict-prototypes -Wno-unused-but-set-variable"
    LOCALVERSION=""
)

case "${1:-build}" in
    clean)
        echo "Removing out-of-tree build directory: ${OUT_DIR}"
        rm -rf "${OUT_DIR}"
        echo "Source tree is clean."
        exit 0
        ;;
    menuconfig)
        mkdir -p "${OUT_DIR}"
        if [[ ! -f "${OUT_DIR}/.config" ]]; then
            make "${MAKE_ARGS[@]}" "${DEFCONFIG}"
        fi
        make "${MAKE_ARGS[@]}" menuconfig
        exit 0
        ;;
    defconfig)
        mkdir -p "${OUT_DIR}"
        make "${MAKE_ARGS[@]}" "${DEFCONFIG}"
        exit 0
        ;;
    build|"")
        mkdir -p "${OUT_DIR}"
        if [[ ! -f "${OUT_DIR}/.config" ]]; then
            echo "=== Configuring ${DEFCONFIG} into ${OUT_DIR} ==="
            make "${MAKE_ARGS[@]}" "${DEFCONFIG}"
        fi
        echo "=== Building kernel Image.gz, dtbs, and modules (-j${JOBS}) ==="
        make "${MAKE_ARGS[@]}" -j"${JOBS}" Image.gz Image.gz-dtb dtbs modules
        echo "=== Build completed successfully ==="
        ls -lh "${OUT_DIR}/arch/arm64/boot/Image" \
               "${OUT_DIR}/arch/arm64/boot/Image.gz" \
               "${OUT_DIR}/arch/arm64/boot/Image.gz-dtb"
        ls -lh "${OUT_DIR}/arch/arm64/boot/dts/mediatek/"*.dtbo 2>/dev/null || true
        ;;
    *)
        echo "Usage: $0 [build|defconfig|menuconfig|clean]"
        exit 1
        ;;
esac
