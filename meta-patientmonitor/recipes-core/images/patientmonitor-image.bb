SUMMARY = "Patient monitor image"
LICENSE = "MIT"

inherit core-image

IMAGE_FEATURES += "ssh-server-openssh"

IMAGE_INSTALL:append = " network-config rsync kernel-modules evtest"

IMAGE_INSTALL:append = " \
    libxkbcommon \
    qtbase-plugins \
    qtdeclarative \
    qtdeclarative-qmlplugins \
    qtdeclarative-plugins \
    freetype \
    fontconfig \
    ttf-dejavu-sans \
    ttf-dejavu-sans-mono \
"
