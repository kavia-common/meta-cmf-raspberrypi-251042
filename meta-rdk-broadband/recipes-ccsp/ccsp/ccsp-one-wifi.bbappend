require ccsp_common_rpi.inc

DEPENDS_remove = " opensync-2.4.1"
DEPENDS_append = " opensync"

CFLAGS_append = " -DWIFI_HAL_VERSION_3 -Wno-error  -D_PLATFORM_RASPBERRYPI_ "
LDFLAGS_append = " -ldl"
