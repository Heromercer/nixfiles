{ inputs, ... }:
{
  flake-file.inputs = {
    nix-alien = {
      url = "github:thiagokokada/nix-alien";
    };
  };

  mercer.nix-alien = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        inputs.nix-alien.packages.${pkgs.stdenv.hostPlatform.system}.nix-alien
      ];
    };
  };
}
