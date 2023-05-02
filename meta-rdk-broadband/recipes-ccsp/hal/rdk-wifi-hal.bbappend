CFLAGS_append = " -D_PLATFORM_RASPBERRYPI_"

EXTRA_OECONF_append = " ${@bb.utils.contains('DISTRO_FEATURES', 'OneWifi', ' RASPBERRY_PI_PORT=true ', '', d)}"
