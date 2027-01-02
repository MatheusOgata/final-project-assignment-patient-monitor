#!/bin/bash
# Compile the tft35a overlay on the host, push it to the board and reboot.

set -eu

BOARD="root@192.168.10.2"
DTS="$(dirname "$(readlink -f "$0")")/meta-patientmonitor/recipes-kernel/tft35a-overlay/files/tft35a-overlay.dts"
DTBO="/tmp/tft35a.dtbo"

echo "=== Compiling $DTS ==="
dtc -I dts -O dtb -o "$DTBO" "$DTS"

echo "=== Pushing to $BOARD:/boot/overlays/ ==="
scp "$DTBO" "$BOARD:/boot/overlays/tft35a.dtbo"

echo "=== Rebooting board ==="
ssh "$BOARD" reboot || true

echo "=== Waiting for the board to come back up ==="
sleep 15
until ssh -o ConnectTimeout=3 "$BOARD" true 2>/dev/null; do
    sleep 2
done

ssh "$BOARD" "dmesg | grep -E 'ads7846|fb0'" || true
