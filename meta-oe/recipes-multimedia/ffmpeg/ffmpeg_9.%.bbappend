FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PR = "r1"

# 0001-0013: the OE-A patches (0004, 0008 and 0013 in the state of
# skyjet18/FFmpeg release/9.0-patched). 0014-0051: playback patches of
# skyjet18/FFmpeg release/9.0-patched (HLS, DASH, AC-4, mov, mpegts,
# WebVTT), each patch names its source commits in its header.
# 0014 is the release/9.0 fix 2120a1d626: drop it with FFmpeg 9.0.3 and
# remove the "pls->input_reuse = 0;" line from 0008.
# 0052-0053: HLS seek fixes on top (backward seeks on the first keyframe
# of the segment, init section served again after a seek).
SRC_URI += "file://0001-makefile-add-demux-header.patch \
            file://0002-fix-mpegts.patch \
            file://0003-allow-to-choose-rtmp-impl-at-runtime.patch \
            file://0004-hls-replace-key-uri.patch \
            file://0005-mips64-cpu-detection.patch \
            file://0006-optimize-aac.patch \
            file://0007-increase-buffer-size.patch \
            file://0008-recheck-discard-flags.patch \
            file://0009-ffmpeg-fix-edit-list-parsing.patch \
            file://0010-rtsp.patch \
            file://0011-dxva2.patch \
            file://0012-add-av_stream_get_first_dts-for-chromium.patch \
            file://0013-ac4-decoder.patch \
            file://0014-hls-fix-byte-range-segments.patch \
            file://0015-configure-mips32r5-r6-checks.patch \
            file://0016-dashdec-cenc-keys.patch \
            file://0017-dashdec-live-manifest-reload.patch \
            file://0018-dashdec-segment-numbers.patch \
            file://0019-dashdec-pts-start-zero.patch \
            file://0020-dashdec-http-options.patch \
            file://0021-dashdec-startover-live-seek.patch \
            file://0022-dashdec-subtitle-segments.patch \
            file://0023-dashdec-common-live-start.patch \
            file://0024-dashdec-http-persistent.patch \
            file://0025-hls-direct-keys.patch \
            file://0026-webvttdec-hls-timestamp-map.patch \
            file://0027-hls-subtitle-requests.patch \
            file://0028-subtitles-seek-search.patch \
            file://0029-hls-event-playlist-seek.patch \
            file://0030-hls-sequence-wrap-resync.patch \
            file://0031-avformat-tls-options-nested.patch \
            file://0032-hls-discontinuity.patch \
            file://0033-dashdec-track-switch.patch \
            file://0034-dashdec-local-files.patch \
            file://0035-hls-preselection.patch \
            file://0036-dashdec-live-window-subtitle-discard.patch \
            file://0037-mpegtsenc-aac-dejitter.patch \
            file://0038-mpegts-stream-id-probe.patch \
            file://0039-hls-stream-identities.patch \
            file://0040-hls-rendition-switch-by-time.patch \
            file://0041-dashdec-end-of-stream.patch \
            file://0042-http-low-speed-limit.patch \
            file://0043-dashdec-url-query.patch \
            file://0044-mov-cenc-key-url.patch \
            file://0045-hls-dashdec-cenc-keys.patch \
            file://0046-hls-key-errors.patch \
            file://0047-hls-skip-image-head.patch \
            file://0048-hls-subtitles-on-demand.patch \
            file://0049-hls-event-start.patch \
            file://0050-fftools-stream-specifier-codec.patch \
            file://0051-tests-hls-dash-http-loopback.patch \
            file://0052-hls-backward-seek-first-keyframe.patch \
            file://0053-hls-init-section-after-seek.patch \
            "

PACKAGECONFIG:append = " gpl libbluray dav1d libfreetype librtmp libxml2 openssl x264 x265 srt"

PACKAGECONFIG[libbluray] = "--enable-libbluray --enable-protocol=bluray,--disable-libbluray,libbluray"
PACKAGECONFIG[dav1d] = "--enable-libdav1d,--disable-libdav1d,dav1d"
PACKAGECONFIG[libfreetype] = "--enable-libfreetype,--disable-libfreetype,freetype"
PACKAGECONFIG[librtmp] = "--enable-librtmp,--disable-librtmp,librtmp rtmpdump"
PACKAGECONFIG[libv4l2] = "--enable-libv4l2,--disable-libv4l2,v4l-utils"
PACKAGECONFIG[libxml2] = "--enable-libxml2,--disable-libxml2,libxml2"

MIPSFPU = "${@bb.utils.contains('TARGET_FPU', 'soft', '--disable-mipsfpu', '--enable-mipsfpu', d)}"

EXTRA_FFCONF = " \
    --prefix=${prefix} \
    --disable-static \
    --disable-runtime-cpudetect \
    --enable-ffprobe \
    --disable-altivec \
    --disable-amd3dnow \
    --disable-amd3dnowext \
    --disable-mmx \
    --disable-mmxext \
    --disable-sse \
    --disable-sse2 \
    --disable-sse3 \
    --disable-ssse3 \
    --disable-sse4 \
    --disable-sse42 \
    --disable-avx \
    --disable-xop \
    --disable-fma3 \
    --disable-fma4 \
    --disable-avx2 \
    --disable-inline-asm \
    --disable-x86asm \
    --disable-fast-unaligned \
    --enable-protocol=http \
    --enable-protocol=rtmp \
    --enable-demuxer=dash \
    --enable-demuxer=rtsp \
    \
    --disable-muxers \
    --enable-muxer=adts \
    --enable-muxer=mpeg1video \
    --enable-muxer=h264 \
    --enable-muxer=mp4 \
    --enable-muxer=ac3 \
    --enable-muxer=aac \
    --enable-muxer=mp3 \
    --enable-muxer=mpeg \
    --enable-muxer=image2 \
    --enable-muxer=mjpeg \
    --enable-muxer=rawvideo \
    --enable-muxer=mpeg2video \
    --enable-muxer=matroska \
    --enable-muxer=m4v \
    --enable-muxer=image2pipe \
    --enable-muxer=apng \
    --enable-muxer=mpegts \
    --enable-muxer=asf \
    --enable-muxer=spdif \
    --enable-muxer=rtsp \
    --disable-encoders \
    --enable-encoder=ac3 \
    --enable-encoder=eac3 \
    --enable-encoder=aac \
    --enable-encoder=mp2 \
    --enable-encoder=mpeg1video \
    --enable-encoder=libx264 \
    --enable-encoder=ljpeg \
    --enable-encoder=mjpeg \
    --enable-encoder=mpeg4 \
    --enable-encoder=jpeg2000 \
    --enable-encoder=jpegls \
    --enable-encoder=png \
    --enable-encoder=rawvideo \
    --enable-encoder=wmav2 \
    --enable-encoder=pcm_s16le \
    --enable-decoder=truehd \
    --enable-decoder=mlp \
    \
    --disable-debug \
    --disable-doc \
    --disable-htmlpages \
    --disable-manpages \
    --disable-podpages \
    --disable-txtpages \
    ${@bb.utils.contains("TARGET_ARCH", "mipsel", "${MIPSFPU} --extra-libs=-latomic --disable-mips32r5 --disable-mipsdsp --disable-mipsdspr2 \
                             --disable-loongson2 --disable-loongson3 --disable-mmi --disable-msa", "", d)} \
    ${@bb.utils.contains("TARGET_ARCH", "arm", "--enable-armv6 --enable-armv6t2 --enable-vfp --enable-neon", "", d)} \
    ${@bb.utils.contains("TUNE_FEATURES", "aarch64", "--enable-armv8 --enable-vfp --enable-neon", "", d)} \
"

BBCLASSEXTEND = "native"
