#!/usr/bin/env bash
set -euo pipefail

FLAKE_TARGET="vivobook-m1403qa"
DISKO_CONFIG="nixos/storage/ext4-luks.nix"
HARDWARE_CONFIG="nixos/hardware/configuration.nix"

echo "==> Generating hardware configuration..."
nixos-generate-config --no-filesystems --show-hardware-config > "${HARDWARE_CONFIG}"

echo "==> Partitioning disks (DESTRUCTIVE)..."
sudo nix \
  --experimental-features "nix-command flakes" \
  run github:nix-community/disko/latest -- \
  --mode destroy,format,mount "${DISKO_CONFIG}"

echo "==> Installing NixOS..."
sudo nixos-install \
  --root /mnt \
  --no-root-passwd \
  --no-channel-copy \
  --flake ".#${FLAKE_TARGET}" \
  --option extra-substituters "https://noctalia.cachix.org" \
  --option extra-trusted-public-keys "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="

echo "==> Installation complete. Powering off in 10 seconds (Ctrl+C to cancel)..."
sleep 10
sudo poweroff