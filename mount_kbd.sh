#!/bin/sh

KEYBOARD_LABEL="/dev/disk/by-label/RPI-RP2"
FIRMWARE="mikastiv_lily58_pro_mikastiv.uf2"

set -e

sudo -v

echo "Waiting for keyboard..."

until [ -b $KEYBOARD_LABEL ]; do
    sleep 0.2
done

sudo mount -o sync $KEYBOARD_LABEL /mnt/keyboard

echo "Flashing firmware..."

sudo cp $FIRMWARE /mnt/keyboard/
sudo umount /mnt/keyboard
