# Rebuild the separate FFmpeg tools

This recipe builds only the open-source ffmpeg/ffprobe programs. It does not require or publish the Simply DJ application source. It is not an installation step for listening to music.

1. Download this public repository and extract it if needed.
2. Download `ffmpeg-8.1.2.tar.xz` from the same Beta 1 release and place it in `ThirdParty/FFmpeg/`.
3. With Apple's developer tools installed on a Mac, run from the repository root:

```sh
shasum -a 256 ThirdParty/FFmpeg/ffmpeg-8.1.2.tar.xz
scripts/build-decoders.sh
```

Expected source SHA-256: `464beb5e7bf0c311e68b45ae2f04e9cc2af88851abb4082231742a74d97b524c`.

The script is the exact recipe used for the shipped compatibility tools: Clang/make, macOS 14 minimum, x86_64 and arm64, universal lipo output, local ad hoc signing. All configure flags are visible in the script. Work stays in `.local/decoder-build`; output is in `Resources/Decoders`. There are no upstream patches and no network downloads in the script. A different Apple toolchain may produce different binary hashes.

Users can replace `Simply DJ.app/Contents/Helpers/ffmpeg` and `ffprobe` with their rebuilt tools. Replacing bundle files invalidates the local signature; re-sign the helpers and your own app copy after replacing them. Modification is optional, for users who want to exercise the rights of the third-party license. The original downloaded app already contains the required tools.

Original sources: [Beta 1 release](https://github.com/Leostop/Simply-DJ-Downloads/releases/tag/v0.2.0-beta.1). [Notices](NOTICE.md), [LGPL 2.1](COPYING.LGPLv2.1), [upstream licenses](LICENSE.md).
