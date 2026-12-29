SUMMARY = "tft35a device tree overlay for the 3.5 inch ILI9486 SPI display"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://tft35a-overlay.dts"

COMPATIBLE_MACHINE = "^rpi$|^raspberrypi"

DEPENDS += "dtc-native"

inherit allarch deploy

do_compile() {
    dtc -I dts -O dtb -o ${WORKDIR}/tft35a.dtbo ${WORKDIR}/tft35a-overlay.dts
}

do_deploy() {
    install -d ${DEPLOYDIR}
    install -m 0644 ${WORKDIR}/tft35a.dtbo ${DEPLOYDIR}/tft35a.dtbo
}

addtask deploy before do_build after do_compile
