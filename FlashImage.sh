#!/bin/bash
# Flash the patientmonitor image to an SD card.
# Usage: ./FlashImage.sh /dev/sdX

set -eu

IMAGE="$(dirname "$(readlink -f "$0")")/build/tmp/deploy/images/raspberrypi4/patientmonitor-image-raspberrypi4.rootfs.wic.bz2"
DEVICE="${1:-}"

if [ -z "$DEVICE" ]; then
    echo "Usage: $0 /dev/sdX" >&2
    exit 1
fi

if [ ! -b "$DEVICE" ]; then
    echo "Error: $DEVICE is not a block device." >&2
    exit 1
fi

if [ ! -f "$IMAGE" ]; then
    echo "Error: image not found: $IMAGE" >&2
    echo "Build it first: bitbake patientmonitor-image" >&2
    exit 1
fi

# Refuse to touch a device that holds the running system.
if lsblk -nro MOUNTPOINTS "$DEVICE" | grep -qE '^(/|/boot|/home)$'; then
    echo "Error: $DEVICE holds a system mount point. Refusing to continue." >&2
    exit 1
fi

echo "Target device:"
lsblk -o NAME,SIZE,TYPE,MODEL,MOUNTPOINTS "$DEVICE"
echo
echo "ALL DATA ON $DEVICE WILL BE ERASED."
read -r -p "Type the device path ($DEVICE) to confirm: " CONFIRM
if [ "$CONFIRM" != "$DEVICE" ]; then
    echo "Aborted."
    exit 1
fi

echo "Unmounting partitions of $DEVICE."
for PART in $(lsblk -nrpo NAME,MOUNTPOINT "$DEVICE" | awk 'NF > 1 {print $1}'); do
    sudo umount "$PART"
done

echo "Flashing the image."
bzcat "$IMAGE" | sudo dd of="$DEVICE" bs=4M status=progress conv=fsync
sync
sudo eject "$DEVICE"

echo "Flashing complete. Insert the SD card into the Raspberry Pi 4 and boot it."
