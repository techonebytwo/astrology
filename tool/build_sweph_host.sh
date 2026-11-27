#!/usr/bin/env bash
# Builds the Swiss Ephemeris shared library (and the `swetest` reference CLI)
# for the host machine from the C sources that ship inside the `sweph` package.
#
# `flutter test` runs in a headless host VM that does not bundle FFI plugins,
# so the astro engine tests load `build/host/libsweph.so` (or .dylib) directly.
#
# Usage: tool/build_sweph_host.sh
set -euo pipefail
cd "$(dirname "$0")/.."

PKG_DIR=$(dart run tool/locate_package.dart sweph)
SRC="$PKG_DIR/native/sweph/src"
OUT=build/host
mkdir -p "$OUT"

SOURCES="swecl.c swedate.c swehel.c swehouse.c swejpl.c swemmoon.c swemplan.c sweph.c swephlib.c"
CC=${CC:-cc}
case "$(uname -s)" in
  Darwin) LIB="$OUT/libsweph.dylib"; SHARED="-dynamiclib" ;;
  *)      LIB="$OUT/libsweph.so";    SHARED="-shared" ;;
esac

( cd "$SRC" && $CC -O2 -fPIC $SHARED -o "$OLDPWD/$LIB" $SOURCES -lm )
( cd "$SRC" && $CC -O2 -o "$OLDPWD/$OUT/swetest" swetest.c $SOURCES -lm )
echo "Built $LIB and $OUT/swetest"
