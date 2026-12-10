{
  nix = {
    channel.enable = false;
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

      substituters = [ ];
      trusted-public-keys = [ ];

      trusted-users = [ "@wheel" ];
      use-xdg-base-directories = true;
      warn-dirty = false;
    };
  };
}
