SUMMARY = "exteplayer3 - media player for E2"
DESCRIPTION = "Core of movie player for E2 based on the libeplayer using the ffmpeg solution"
SECTION = "multimedia"
LICENSE = "GPL-2.0-only"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/GPL-2.0-only;md5=801f80980d171dd6425610833a22dbe6"

DEPENDS = "ffmpeg-ext zlib bzip2 libxml2 xz libbluray openssl librtmp libudfread"
RDEPENDS:${PN} += "ffmpeg-ext-libs libxml2 zlib bzip2 liblzma libbluray openssl librtmp libudfread"

inherit gitpkgv autotools pkgconfig upx-compress

SRCREV = "${AUTOREV}"

# The version of the package is the version of the player, read from the
# source when the package is made (as GITPKGV, the source is there then), so
# a new player version needs no change here: EXTEPLAYER3_VERSION in
# include/version.h, in older trees the number after the EPLAYER3_EXTENDED
# message in main/exteplayer.c. While the recipe is parsed the source is not
# there yet: 0.
def exteplayer3_version(d):
    import os
    import re
    s = d.getVar('S')
    try:
        with open(os.path.join(s, 'include', 'version.h'), encoding='utf-8', errors='replace') as f:
            m = re.search(r'^\s*#\s*define\s+EXTEPLAYER3_VERSION\s+(\d+)', f.read(), re.M)
        if m:
            return m.group(1)
    except OSError:
        pass
    try:
        with open(os.path.join(s, 'main', 'exteplayer.c'), encoding='utf-8', errors='replace') as f:
            m = re.search(r'EPLAYER3_EXTENDED.*?"\s*,\s*(\d+)\s*[,)]', f.read(), re.S)
        if m:
            return m.group(1)
    except OSError:
        pass
    return '0'

EXTEPLAYER3_VERSION = "${@exteplayer3_version(d)}"
# not part of the task signatures (it differs between parsing and packaging)
EXTEPLAYER3_VERSION[vardepvalue] = ""

PV = "git"
PKGV = "${EXTEPLAYER3_VERSION}+git${GITPKGV}"

SRC_URI:openbh = "git://github.com/BlackHole/exteplayer3.git;branch=master;protocol=https"
SRC_URI:openvix = "git://github.com/OpenViX/exteplayer3.git;branch=master;protocol=https"
SRC_URI = "git://github.com/oe-alliance/exteplayer3.git;branch=master;protocol=https"

EXTRA_OECONF = ""

PACKAGECONFIG ??= ""
PACKAGECONFIG:append:dreamone = " dreamnextgen"
PACKAGECONFIG:append:dreamtwo = " dreamnextgen"
PACKAGECONFIG:append:gtxcombo = " dreamnextgen"
PACKAGECONFIG[dreamnextgen] = "--enable-dreamnextgen,--disable-dreamnextgen,alsa-lib"

LDFLAGS:append = " \
    -L${STAGING_LIBDIR}/ffmpeg-ext \
    -Wl,-rpath,/usr/lib/ffmpeg-ext \
    -Wl,-rpath-link,${STAGING_LIBDIR}/ffmpeg-ext \
"

# ffmpeg-ext ships its own pkg-config dir under libdir/ffmpeg-ext/pkgconfig
# — make configure see it ahead of the system ffmpeg .pc.
do_configure:prepend() {
    export PKG_CONFIG_PATH="${STAGING_LIBDIR}/ffmpeg-ext/pkgconfig:${PKG_CONFIG_PATH}"
}

INSANE_SKIP:${PN} += "ldflags rpaths"
