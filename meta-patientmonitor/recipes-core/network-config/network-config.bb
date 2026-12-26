SUMMARY = "Static Ethernet configuration"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = " \
    file://interfaces \
    file://network-config.service \
"

S = "${WORKDIR}"

RDEPENDS:${PN} += "ifupdown"

inherit systemd

SYSTEMD_SERVICE:${PN} = "network-config.service"
SYSTEMD_AUTO_ENABLE = "enable"

do_install() {
    install -d ${D}${sysconfdir}/network
    install -m 0644 ${S}/interfaces ${D}${sysconfdir}/network/interfaces

    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${S}/network-config.service ${D}${systemd_system_unitdir}/network-config.service
}

FILES:${PN} = " \
    ${sysconfdir}/network/interfaces \
    ${systemd_system_unitdir}/network-config.service \
"
