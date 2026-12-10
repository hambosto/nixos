{ inputs, ... }:
[
  (final: prev: {
    crates-docs = prev.callPackage ../packages/crates-docs.nix { };
    freepi-bridge = prev.callPackage ../packages/freepi-bridge.nix { };
    harmonyos-sans = prev.callPackage ../packages/harmonyos-sans.nix { };
    meetingly = prev.callPackage ../packages/meetingly.nix { };
    pokego = prev.callPackage ../packages/pokego.nix { };
  })
  inputs.nix-vscode-extensions.overlays.default
  inputs.noctalia.overlays.default
  inputs.nur.overlays.default
  inputs.umbriel.overlays.default
]
