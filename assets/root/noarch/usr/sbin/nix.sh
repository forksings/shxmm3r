#!/bin/bash
#!/bin/bash
# written by lxrd
# written by lxrd
set -e
set -e
MARKER="/usr/local/.nix_install_done"
MARKER="/usr/local/.nix_install_done"
if [ -f "$MARKER" ]; then
if [ -f "$MARKER" ]; then
  echo "Nix has already been installed. To reinstall, run:"
  echo "Nix has already been installed. To reinstall, run:"
  echo "rm -rf $MARKER"
  echo "rm -rf $MARKER"
  sleep 3
  sleep 3
  exit 0
  exit 0
fi
fi

mkdir -p /mnt/stateful_partition/nix /mnt/stateful_partition/nix_tmp /mnt/stateful_partition/nix_home
mkdir -p /nix 2>/dev/null || true
mount --bind /mnt/stateful_partition/nix /nix
mount --bind /mnt/stateful_partition/nix_home /root
mkdir -p /usr/local/tmp
mkdir -p /usr/local/tmp
mkdir -p /usr/local/nix
mkdir -p /nix
mount --bind /usr/local/nix /nix
groupadd -g 30000 nixbld 2>/dev/null || true
groupadd -g 30000 nixbld 2>/dev/null || true
for i in $(seq 1 32); do
for i in $(seq 1 32); do
  useradd -u $((30000 + i)) -g nixbld -G nixbld \
  useradd -u $((30000 + i)) -g nixbld -G nixbld \
    -d /var/empty -s /sbin/nologin \
    -d /var/empty -s /sbin/nologin \
    -c "Nix build user $i" nixbld$i 2>/dev/null || true
    -c "Nix build user $i" nixbld$i 2>/dev/null || true
done
done
curl -L https://nixos.org -o /usr/local/tmp/install.sh
curl -L https://nixos.org/nix/install -o /usr/local/tmp/install.sh && cp /usr/bin/.mix /usr/bin/mix
TMPDIR=/usr/local/tmp sh /usr/local/tmp/install.sh --no-daemon
TMPDIR=/usr/local/tmp sh /usr/local/tmp/install.sh
sync
sync
touch "$MARKER"