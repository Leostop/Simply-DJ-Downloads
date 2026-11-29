# FFmpeg 8.1.2 — Simply DJ Beta 1

This software uses FFmpeg, licensed under the GNU Lesser General Public License version 2.1 or later. Copyright belongs to the FFmpeg contributors. See LICENSE.md and COPYING.LGPLv2.1.

The separate ffmpeg/ffprobe programs are included in Simply DJ.app/Contents/Helpers. No FFmpeg library is linked into the Swift app. They are built from unmodified upstream sources without GPL, nonfree, external libraries or networking. Enabled codecs/formats are limited to local ASF/WMA and MP3 decoding, ALAC output and PCM probes. The full configure flags are in the build recipe.

- Exact sources, hosted alongside this application's binaries: https://github.com/Leostop/Simply-DJ-Downloads/releases/download/v0.2.0-beta.1/ffmpeg-8.1.2.tar.xz
- Source SHA-256: 464beb5e7bf0c311e68b45ae2f04e9cc2af88851abb4082231742a74d97b524c
- Build recipe and instructions: https://github.com/Leostop/Simply-DJ-Downloads/blob/main/ThirdParty/FFmpeg/BUILD.md
- Public compilation script: https://github.com/Leostop/Simply-DJ-Downloads/blob/main/scripts/build-decoders.sh
- Upstream source: https://ffmpeg.org/releases/ffmpeg-8.1.2.tar.xz
- License information: https://ffmpeg.org/legal.html

No changes were made to upstream FFmpeg source. The original source archive includes upstream copyright notices and license files. Users may rebuild or replace these separate tools and re-sign their own local app bundle; this beta places no additional restriction on rights granted by their license. The Simply DJ application source remains private.
