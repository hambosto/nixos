{ inputs, ... }:
[
  (final: prev: {
    crates-docs = prev.callPackage ../pkgs/crates-docs.nix { };
    freepi-bridge = prev.callPackage ../pkgs/freepi-bridge.nix { };
    harmonyos-sans = prev.callPackage ../pkgs/harmonyos-sans.nix { };
    meetingly = prev.callPackage ../pkgs/meetingly.nix { };
    pokego = prev.callPackage ../pkgs/pokego.nix { };
  })
  inputs.nix-vscode-extensions.overlays.default
  inputs.noctalia.overlays.default
  inputs.nur.overlays.default
  inputs.umbriel.overlays.default
]
