FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

PR:append = ".0"

SRC_URI += "\
    file://keep.d/${BPN} \
"
FILES:${PN} += "\
    ${base_libdir}/upgrade/keep.d \
"

do_configure:append() {
    # Needed for maintenance access
    echo "#define DROPBEAR_RSA_SHA1 1" >> ${B}/localoptions.h
}

do_install:append() {
    install -d ${D}${sysconfdir}/default
    echo 'DROPBEAR_EXTRA_ARGS="-s"' > ${D}${sysconfdir}/default/dropbear

    # Keep SSH host key from being erased on update
    install -d ${D}${base_libdir}/upgrade/keep.d
    install -m 0644 ${UNPACKDIR}/keep.d/${PN} ${D}${base_libdir}/upgrade/keep.d
}
