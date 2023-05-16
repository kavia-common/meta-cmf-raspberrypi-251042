require ccsp_common_rpi.inc

FILESEXTRAPATHS_prepend := "${THISDIR}/ccsp-wifi-agent:"

DEPENDS_remove = " opensync-2.4.1"
DEPENDS_append = " opensync"

CFLAGS_append = " -DWIFI_HAL_VERSION_3 -Wno-error  -D_PLATFORM_RASPBERRYPI_ "
LDFLAGS_append = " -ldl"

SRC_URI += " \
    file://checkwifi.sh \
    file://bridge_mode.sh \
"
do_install_append(){
    install -m 777 ${WORKDIR}/checkwifi.sh ${D}/usr/ccsp/wifi/
    install -m 777 ${WORKDIR}/bridge_mode.sh ${D}/usr/ccsp/wifi/
}

FILES_${PN} += " \
    ${prefix}/ccsp/wifi/checkwifi.sh \
    ${prefix}/ccsp/wifi/bridge_mode.sh \
"
