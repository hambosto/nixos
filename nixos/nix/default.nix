{
  config,
  inputs,
  lib,
  ...
}:
{
  nix = {
    channel.enable = false;
    registry = lib.mapAttrs (_: input: { flake = input; }) inputs;

    settings = {
      allowed-users = [ "@wheel" ];
      auto-optimise-store = true;

      experimental-features = [
        "flakes"
        "nix-command"
      ];

      extra-substituters = [
        "https://noctalia.cachix.org"
      ];

      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];

      nix-path = lib.mapAttrsToList (name: value: "${name}=${value.to.path}") config.nix.registry;

      substituters = [ "https://nix-community.cachix.org" ];
      trusted-public-keys = [ "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=" ];

      trusted-users = [ "@wheel" ];
      use-xdg-base-directories = true;
      warn-dirty = false;
    };
  };
}
