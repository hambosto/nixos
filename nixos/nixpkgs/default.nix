{ inputs, ... }:
{
  nixpkgs = {
    config = {
      allowBroken = true;
      allowUnfree = true;
    };
    flake = {
      setFlakeRegistry = false;
      setNixPath = false;
    };
    overlays = import ../../overlays { inherit inputs; };
  };
}
