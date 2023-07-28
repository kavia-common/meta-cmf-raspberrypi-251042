require ccsp_common_rpi.inc

FILESEXTRAPATHS_prepend := "${THISDIR}/ccsp-wifi-agent:${THISDIR}/files:"

SRC_URI_append = " file://0001-REFPLTB-2452-REFPLTB-2474-Added-required-RPI-changes.patch;apply=no"
SRC_URI_append = " file://0001-REFPLTB-2510-REFPLTB-2513-Radio-Stats-of-2g-and-5g-a.patch;apply=no"

do_rpi_patches () {
    cd ${S}
    if [ ! -e patch_applied ]; then
        bbnote "Patching 0001-REFPLTB-2452-REFPLTB-2474-Added-required-RPI-changes.patch"
        patch -p1 < ${WORKDIR}/0001-REFPLTB-2452-REFPLTB-2474-Added-required-RPI-changes.patch
        patch -p1 < ${WORKDIR}/0001-REFPLTB-2510-REFPLTB-2513-Radio-Stats-of-2g-and-5g-a.patch
        touch patch_applied
    fi
}
addtask rpi_patches after do_unpack before do_configure

DEPENDS_remove = " opensync-2.4.1"
DEPENDS_append = " opensync"

CFLAGS_append = " -DWIFI_HAL_VERSION_3 -Wno-error  -D_PLATFORM_RASPBERRYPI_ "
LDFLAGS_append = " -ldl"

SRC_URI += " \
    file://checkwifi.sh \
    file://bridge_mode.sh \
    file://onewifi_pre_start.sh \
"
do_install_append(){
    install -m 777 ${WORKDIR}/checkwifi.sh ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/bridge_mode.sh ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/onewifi_pre_start.sh ${D}/usr/ccsp/wifi/
}

FILES_${PN} += " \
    ${prefix}/ccsp/wifi/checkwifi.sh \
    ${prefix}/ccsp/wifi/bridge_mode.sh \
    ${prefix}/ccsp/wifi/onewifi_pre_start.sh \
    /usr/bin/wifi_events_consumer \
"
