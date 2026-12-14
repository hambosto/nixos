{
  # Limine + Secure Boot (sbctl signing; keys auto-generated and enrolled
  # when the bootloader is installed: `nixos-install` / `nixos-rebuild switch`).
  #
  # Fresh install:
  #   1. Firmware: put Secure Boot in Setup Mode.
  #   2. Run `./install.sh` (powers off when done — let it).
  #   3. Boot once, confirm it works, then exit Setup Mode in firmware.
  #   4. Verify: `bootctl status` shows `Secure Boot: enabled (user)`.
  #
  # If not: re-enter Setup Mode and rerun
  #   sudo nixos-rebuild switch --flake .#vivobook-m1403qa
  # Auto-enroll only runs when keys are created; with existing keys in
  # /var/lib/sbctl, enroll manually (still in Setup Mode):
  #   sbctl enroll-keys --microsoft --firmware-builtin
  #
  # Optional TPM2 LUKS unlock (only after Secure Boot is enabled):
  #   sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 --wipe-slot=tpm2 /dev/nvme0n1p2
  # PCR 7 only; without a PIN it's convenience, not theft protection.
  boot.loader = {
    efi.canTouchEfiVariables = true;
    limine = {
      enable = true;
      efiSupport = true;
      secureBoot = {
        enable = true;
        autoEnrollKeys.enable = true;
      };
    };
    systemd-boot.enable = false;
  };
}
