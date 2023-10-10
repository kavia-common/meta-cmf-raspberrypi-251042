FILESEXTRAPATHS_prepend := "${THISDIR}/files:"

CFLAGS_raspberrypi4-64 += " -fpermissive "
CXXFLAGS_raspberrypi4-64 += " -fpermissive "

SRC_URI += "file://fix-invalid-length-in-OpenSSL-function-calls.patch"