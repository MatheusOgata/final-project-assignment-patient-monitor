SUMMARY = "Patient monitor image"
LICENSE = "MIT"

inherit core-image

IMAGE_FEATURES += "ssh-server-openssh"

IMAGE_INSTALL:append = " network-config rsync kernel-modules evtest"
