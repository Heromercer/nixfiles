{ inputs, ... }:
{
  imports = [ inputs.flake-file.flakeModules.dendritic ];

  flake-file = {
    description = "Flake for my machines";

    inputs = {
      nixpkgs.url = "nixpkgs/nixos-26.11";
      nixpkgs-unstable.url = "nixpkgs/nixos-unstable";

      home-manager = {
        url = "github:nix-community/home-manager/release-26.11";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      flake-file = {
        url = "github:denful/flake-file";
      };

      flake-parts = {
        url = "github:hercules-ci/flake-parts";
        inputs.nixpkgs-lib.follows = "nixpkgs";
      };

      import-tree.url = "github:vic/import-tree";
      systems.url = "github:nix-systems/default-linux";
      den.url = "github:vic/den";
    };
  };
}
