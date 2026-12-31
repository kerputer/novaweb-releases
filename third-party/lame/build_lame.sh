#!/usr/bin/env bash
# Builds the LAME MP3 encoder libraries that NovaWeb's MP3 recorder loads
# NovaWeb loads the library at run time; nothing of LAME is compiled into NovaWeb.
#
#   macOS arm64 and x86_64:             native/lame/macos-{arm64,x64}/libmp3lame.dylib
#   Windows x64 (MinGW-w64 cross):      native/lame/windows-x64/libmp3lame.dll
#
# Source: the official LAME release tarball from SourceForge, checked against
# the SHA-256 below. LAME is LGPL; NovaWeb links it dynamically only.
#
# Needs: macOS with the Xcode command line tools; for Windows, MinGW-w64
# (`brew install mingw-w64`). Usage, from app/:
#   tool/build_lame.sh [macos] [windows]      (both when no argument)
set -euo pipefail

LAME_VERSION="4.0"
LAME_SHA256="3df5124d5ad3a98312ffd7ba6a9b36230e4f8a3e66d3ce0f425e336c32d216eb"
LAME_URL="https://downloads.sourceforge.net/project/lame/lame/${LAME_VERSION}/lame-${LAME_VERSION}.tar.gz"

here="$(cd "$(dirname "$0")/.." && pwd)"
out="$here/native/lame"
work="$(mktemp -d "${TMPDIR:-/tmp}/lame-build.XXXXXX")"
trap 'rm -rf "$work"' EXIT

targets=("$@")
[ ${#targets[@]} -eq 0 ] && targets=(macos windows)

tarball="$work/lame-${LAME_VERSION}.tar.gz"
curl -fsSL -o "$tarball" "$LAME_URL"
echo "${LAME_SHA256}  ${tarball}" | shasum -a 256 -c -

# Library only: no frontend, no decoder (NovaWeb only encodes). LAME's
# configure asks for pkg-config even when nothing uses it.
common=(--enable-shared --disable-static --disable-frontend --disable-decoder --disable-gtktest)

unpack() {
  rm -rf "$work/src-$1"
  mkdir -p "$work/src-$1"
  tar -xzf "$tarball" -C "$work/src-$1" --strip-components 1
}

build_macos() {
  for arch in arm64 x86_64; do
    unpack "mac-$arch"
    local host=aarch64-apple-darwin dir=macos-arm64
    [ "$arch" = x86_64 ] && host=x86_64-apple-darwin dir=macos-x64
    (
      cd "$work/src-mac-$arch"
      PKG_CONFIG=/usr/bin/true \
        CFLAGS="-arch $arch -O2 -mmacosx-version-min=11.0" \
        LDFLAGS="-arch $arch -mmacosx-version-min=11.0 -Wl,-headerpad_max_install_names" \
        ./configure --host="$host" "${common[@]}" >/dev/null
      make -j"$(sysctl -n hw.ncpu)" >/dev/null
    )
    # One thin library per architecture: Flutter runs the build hook once
    # per architecture and joins the slices itself.
    mkdir -p "$out/$dir"
    cp "$work/src-mac-$arch/libmp3lame/.libs/libmp3lame.0.dylib" "$out/$dir/libmp3lame.dylib"
    install_name_tool -id "@rpath/libmp3lame.dylib" "$out/$dir/libmp3lame.dylib"
    strip -x "$out/$dir/libmp3lame.dylib"
    # Ad-hoc signature; the app build re-signs it with the app's identity.
    codesign --force --sign - "$out/$dir/libmp3lame.dylib"
    lipo -info "$out/$dir/libmp3lame.dylib"
  done
}

build_windows() {
  command -v x86_64-w64-mingw32-gcc >/dev/null || { echo "MinGW-w64 not found (brew install mingw-w64)"; exit 1; }
  unpack win
  (
    cd "$work/src-win"
    # Static libgcc: the DLL then needs only Windows' own C runtime.
    PKG_CONFIG=/usr/bin/true \
      CFLAGS="-O2" LDFLAGS="-static-libgcc -Wl,--no-insert-timestamp" \
      ./configure --host=x86_64-w64-mingw32 "${common[@]}" >/dev/null
    make -j"$(sysctl -n hw.ncpu 2>/dev/null || nproc)" >/dev/null
  )
  mkdir -p "$out/windows-x64"
  cp "$work/src-win/libmp3lame/.libs/libmp3lame-0.dll" "$out/windows-x64/libmp3lame.dll"
  x86_64-w64-mingw32-strip "$out/windows-x64/libmp3lame.dll"
  x86_64-w64-mingw32-objdump -p "$out/windows-x64/libmp3lame.dll" | grep "DLL Name" || true
}

for t in "${targets[@]}"; do
  case "$t" in
    macos) build_macos ;;
    windows) build_windows ;;
    *) echo "unknown target $t"; exit 2 ;;
  esac
done

# LAME's licence text (LGPL), shipped next to the binaries.
cp "$(ls -d "$work"/src-*/ | head -1)COPYING" "$out/COPYING"
(cd "$out" && shasum -a 256 macos-arm64/libmp3lame.dylib macos-x64/libmp3lame.dylib windows-x64/libmp3lame.dll 2>/dev/null > SHA256SUMS || true)
cat "$out/SHA256SUMS"
