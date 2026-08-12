PR:append = ".0"

INSANE_SKIP:${PN}-misc += "staticdev"

# We are compiling all Python files in ROOTFS_POSTPROCESS_COMMAND.
INCLUDE_PYCS = "0"

PACKAGECONFIG:remove = "gdbm"
