PR:append = ".0"

do_install:append() {
    rm -rf ${D}${PYTHON_SITEPACKAGES_DIR}/tests
    rm -rf ${D}${PYTHON_SITEPACKAGES_DIR}/docs
}
