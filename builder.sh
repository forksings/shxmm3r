#!/bin/bash

[ "$EUID" != 0 ] && exec sudo bash "$0" "$@"
[ -z "$1" ] && echo "Usage: sudo bash builder.sh /path/to/stock/shim" && exit 1

shim="$1"
pwd2=$(pwd)

sgdisk -e "$shim" >/dev/null 2>&1
sgdisk -d 1 -d 4 -d 5 -d 6 -d 7 -d 8 -d 9 -d 10 -d 11 -d 12 "$shim" >/dev/null 2>&1

loop=$(losetup -fP --show "$shim")
printf '\000' | dd of="${loop}p3" seek=1127 conv=notrunc count=1 bs=1 2>/dev/null
e2fsck -fy "${loop}p3" >/dev/null
resize2fs -M "${loop}p3" >/dev/null
printf '\377' | dd of="${loop}p3" seek=1127 conv=notrunc count=1 bs=1 2>/dev/null

mkdir -p shimrootfsmnt
mount -o ro "${loop}p3" shimrootfsmnt
arch="x86_64"
file shimrootfsmnt/bin/bash 2>/dev/null | grep -qi "arm" && arch="aarch64"
umount shimrootfsmnt

block_size=$(tune2fs -l "${loop}p3" | grep "Block size:" | tr -dc '0-9')
block_count=$(tune2fs -l "${loop}p3" | grep "Block count:" | tr -dc '0-9')
p3_sectors=$((block_count * block_size / 512))
losetup -d "$loop"

cgpt add -i 3 -s "$p3_sectors" "$shim"

echo "+,-" | sfdisk -N 2 --move-data "$shim" >/dev/null 2>&1
echo "+,-" | sfdisk -N 3 --move-data "$shim" >/dev/null 2>&1

truncate -s +100M "$shim"
sgdisk -e "$shim" >/dev/null
sgdisk -n 4:0:+4M -t 4:3CB8E202-3B7E-47DD-8A3C-7FF2A13CFCEC -c 4:"ROOT-A" "$shim" >/dev/null
sgdisk -n 1:0:+80M -t 1:EBD0A0A2-B9E5-4433-87C0-68B6B72699C7 -c 1:"SHXMM3R" "$shim" >/dev/null

loop=$(losetup -fP --show "$shim")
mkfs.ext2 -F -b 4096 -L ROOT-A "${loop}p4" >/dev/null
mkfs.ext4 -F -b 4096 -L SHXMM3R "${loop}p1" >/dev/null

mkdir -p shimrootfsmnt shimbootmnt
mount "${loop}p1" shimrootfsmnt
mount "${loop}p4" shimbootmnt

mkdir -p shimbootmnt/bin shimbootmnt/root shimbootmnt/etc/init
cp -R "$pwd2/assets/bootstrap/noarch/"* "$pwd2/assets/bootstrap/$arch/"* shimbootmnt/
chmod -R +x shimbootmnt

cp -a "$pwd2/assets/." shimrootfsmnt/
rm -rf shimrootfsmnt/bootstrap shimrootfsmnt/lost+found
chmod -R +x shimrootfsmnt


umount "${loop}p1"
umount "${loop}p4"
rmdir shimrootfsmnt shimbootmnt
sync
losetup -d "$loop"

sgdisk -r 3:4 "$shim" >/dev/null
p1_end=$(($(cgpt show -i 1 -b -n -q "$shim") + $(cgpt show -i 1 -s -n -q "$shim")))
truncate -s $(((p1_end + 34) * 512)) "$shim"
sgdisk -e "$shim" >/dev/null

echo "CREDITS"
echo "sh1mmer contributers"
echo "enjoy or not your choice"
