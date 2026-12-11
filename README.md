# NixOS Configuration

My personal NixOS + Home Manager config for an ASUS Vivobook M1403QA
(`vivobook-m1403qa`, user `ilham`). Desktop is Umbriel with Noctalia,
themed by Stylix.

## Layout

```
flake.nix        inputs, the vivobook-m1403qa output
install.sh       automated install
assets/          wallpaper, avatar, Ghostty shader, fastfetch logo
overlays/        custom packages from pkgs/, plus NUR and others
nixos/           system configuration
home-manager/    user configuration
```

## Setup

- Limine boots with Secure Boot; keys enroll during install
- Disk: GPT, 500 MiB ESP + LUKS2/ext4 root (`nixos/storage/ext4-luks.nix`)
- PipeWire audio, greetd login, Fish shell
- Documentation, Bluetooth, coredump, persistent journal, log rotation,
  and virtualisation are off

## Install

Use the NixOS minimal ISO.

> ⚠️ **Warning:** `install.sh` reformats `/dev/nvme0n1`. Whatever is on
> that disk gets deleted.

Put Secure Boot in Setup Mode in BIOS first. Enrollment happens during
install, so this has to happen before `./install.sh` runs. Afterwards,
enable Secure Boot again and check with `bootctl status`.

```bash
nix-shell -p git
git clone https://github.com/hambosto/nixos.git
cd nixos
./install.sh
```

The script generates the hardware config, partitions the disk with
disko, installs the system, then powers off after 10 seconds. Log in as
`ilham` after the LUKS prompt. There is no root password; use `sudo`.

Optional TPM unlock (PCR 7 only):

```bash
sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 --wipe-slot=tpm2 /dev/nvme0n1p2
```

## Update

```bash
nh os switch
nix flake update   # when updating inputs
```

Both `stateVersion`s are `27.05`. Leave them alone on routine upgrades.

## Notes

- This is my personal config for this laptop. If you reuse it, change at
  least the password hash (`nixos/system/users.nix`), git identity
  (`home-manager/dev/vcs/git.nix`), hostname, and timezone.
- Journald stores nothing persistently and coredump is off, so logs
  only exist for the current boot.
- MIT. See [LICENSE](LICENSE).
