{
  description = "A simple flake for an atomic system";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    firefox-gnome-theme = {
      url = "github:rafaelmardojai/firefox-gnome-theme";
      flake = false;
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia.url = "github:noctalia-dev/noctalia/cachix";

    stylix = {
      url = "github:nix-community/stylix";
      inputs.firefox-gnome-theme.follows = "firefox-gnome-theme";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nur.follows = "nur";
    };

    umbriel.url = "github:noctalia-dev/umbriel/cachix";
  };

  outputs = inputs: {
    nixosConfigurations.vivobook-m1403qa = inputs.nixpkgs.lib.nixosSystem {
      modules = [ ./nixos/configuration.nix ];
      specialArgs = { inherit inputs; };
    };
  };
}
