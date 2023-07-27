FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

SRC_URI_append = " file://0001-REFPLTB-2452-REFPLTB-2371-Need-to-add-new-missing-ap.patch;apply=no"
SRC_URI_append = " file://0001-REFPLTB-2522-Could-not-set-interface-type-as-AP-for-.patch;apply=no"

do_rpi_patches () {
    cd ${S}/../
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001-REFPLTB-2452-REFPLTB-2371-Need-to-add-new-missing-ap.patch"
        patch -p1 < ${WORKDIR}/0001-REFPLTB-2452-REFPLTB-2371-Need-to-add-new-missing-ap.patch
        patch -p1 < ${WORKDIR}/0001-REFPLTB-2522-Could-not-set-interface-type-as-AP-for-.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_configure

CFLAGS_append = " -D_PLATFORM_RASPBERRYPI_  -DRASPBERRY_PI_PORT "
CFLAGS_append_kirkstone = " -fcommon"
EXTRA_OECONF_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'OneWifi', ' ONE_WIFIBUILD=true ', '', d)}"
EXTRA_OECONF_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'OneWifi', ' RASPBERRY_PI_PORT=true ', '', d)}"
