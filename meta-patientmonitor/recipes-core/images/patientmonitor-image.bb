SUMMARY = "Patient monitor image"
LICENSE = "MIT"

inherit core-image

IMAGE_INSTALL:append = " network-config"
