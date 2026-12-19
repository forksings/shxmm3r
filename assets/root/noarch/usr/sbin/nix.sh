#!/bin/bash
# written by lxrd
set -e

MARKER="/usr/local/.nix_install_done"

if [ -f "$MARKER" ]; then
  echo "Nix has already been installed. To reinstall, run:"
  echo "rm -rf $MARKER"
  sleep 3
  exit 0
fi

# 2. Set up writable directories on the stateful partition
mkdir -p /mnt/stateful_partition/nix /mnt/stateful_partition/nix_tmp /mnt/stateful_partition/nix_home

# 3. Bind-mount /nix and /root onto stateful so the stock installer writes there
mkdir -p /nix 2>/dev/null || true
mount --bind /mnt/stateful_partition/nix /nix
mount --bind /mnt/stateful_partition/nix_home /root

mkdir -p /usr/local/tmp

groupadd -g 30000 nixbld 2>/dev/null || true
for i in $(seq 1 32); do
  useradd -u $((30000 + i)) -g nixbld -G nixbld \
    -d /var/empty -s /sbin/nologin \
    -c "Nix build user $i" nixbld$i 2>/dev/null || true
done

curl -L https://nixos.org -o /usr/local/tmp/install.sh
TMPDIR=/usr/local/tmp sh /usr/local/tmp/install.sh --no-daemon
sync

touch "$MARKER"
