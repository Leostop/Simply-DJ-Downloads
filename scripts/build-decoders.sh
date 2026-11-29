#!/bin/bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
source_archive="$PWD/ThirdParty/FFmpeg/ffmpeg-8.1.2.tar.xz"
expected=464beb5e7bf0c311e68b45ae2f04e9cc2af88851abb4082231742a74d97b524c
actual="$(shasum -a 256 "$source_archive" | cut -d ' ' -f1)"
test "$actual" = "$expected"
root="$PWD"
mkdir -p .local/decoder-build Resources/Decoders
if [[ ! -d .local/decoder-build/ffmpeg-8.1.2 ]]; then tar -xf "$source_archive" -C .local/decoder-build; fi
sdk="$(xcrun --show-sdk-path)"
for arch in x86_64 arm64; do
  build="$root/.local/decoder-build/$arch"
  mkdir -p "$build"
  if [[ ! -e "$build/src" ]]; then ln -s ../ffmpeg-8.1.2 "$build/src"; fi
  build_key="$(shasum -a 256 scripts/build-decoders.sh | cut -d ' ' -f1)"
  if [[ ! -f "$build/ffmpeg" || ! -f "$build/ffprobe" || "$(cat "$build/build-key" 2>/dev/null || true)" != "$build_key" ]]; then
    (cd "$build"
      src/configure --target-os=darwin --arch="$arch" --enable-cross-compile --cc=clang --sysroot="$sdk" \
        --extra-cflags="-arch $arch -mmacosx-version-min=14.0" --extra-ldflags="-arch $arch -mmacosx-version-min=14.0" \
        --disable-autodetect --disable-everything --disable-gpl --disable-nonfree --disable-version3 \
        --disable-shared --enable-static --disable-network --disable-asm --disable-debug --disable-doc --enable-small \
        --disable-avdevice --disable-swscale --disable-ffplay --enable-ffmpeg --enable-ffprobe \
        --enable-protocol=file,pipe,fd --enable-demuxer=asf,mp3 --enable-parser=mpegaudio \
        --enable-decoder=wmav1,wmav2,wmapro,wmavoice,wmalossless,mp3,mp3float \
        --enable-encoder=alac,pcm_s16le --enable-muxer=ipod,pcm_s16le \
        --enable-filter=abuffer,abuffersink,aresample,aformat,anull \
        > configure.log 2>&1
      make -j "${SIMPLYDJ_BUILD_JOBS:-4}" ffmpeg ffprobe > build.log 2>&1
      printf '%s' "$build_key" > build-key
    )
  fi
 done
for program in ffmpeg ffprobe; do
  lipo -create ".local/decoder-build/x86_64/$program" ".local/decoder-build/arm64/$program" -output "Resources/Decoders/$program"
  strip -S -x "Resources/Decoders/$program"
  codesign --force --sign - "Resources/Decoders/$program"
 done
cp ThirdParty/FFmpeg/COPYING.LGPLv2.1 Resources/Decoders/
cp ThirdParty/FFmpeg/LICENSE.md Resources/Decoders/
cp ThirdParty/FFmpeg/NOTICE.md Resources/Decoders/
Resources/Decoders/ffmpeg -version | head -3
Resources/Decoders/ffmpeg -L > Resources/Decoders/BUILD-LICENSE.txt 2>&1
if ! /usr/bin/grep -q 'GNU Lesser General Public' Resources/Decoders/BUILD-LICENSE.txt; then exit 1; fi
for program in ffmpeg ffprobe; do
 lipo "Resources/Decoders/$program" -verify_arch x86_64 arm64
 otool -L "Resources/Decoders/$program"
 done
