#!/bin/bash
set -e

PART=$(findmnt -no SOURCE /mnt/stateful_partition)
[ -z "$PART" ] && echo "/mnt/stateful_partition not mounted" && exit 1

# 2. Extract the parent disk (e.g. /dev/sda or /dev/mmcblk1) and partition number (1)
DISK=$(lsblk -no PKNAME "$PART")
DISK="/dev/$DISK"
PARTNUM=$(cat "/sys/class/block/$(basename "$PART")/partition")

echo "Expanding $PART on $DISK to fill remaining drive space..."

# 3. Move the backup GPT header to the actual end of the USB drive
sgdisk -e "$DISK" >/dev/null


echo ",+" | sfdisk -N "$PARTNUM" --no-reread "$DISK" >/dev/null
partx -u -n "$PARTNUM" "$DISK"


resize2fs "$PART"

echo "Done! New size:"
df -h /mnt/stateful_partition
