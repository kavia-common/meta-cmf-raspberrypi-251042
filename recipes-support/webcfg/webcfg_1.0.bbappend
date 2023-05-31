FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
                    
SRC_URI_append += " ${@bb.utils.contains('DISTRO_FEATURES', 'webconfig_bin', 'file://webconfig_metadata.json', '', d)}" 
