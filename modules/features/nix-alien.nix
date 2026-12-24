{ inputs, ... }:
{
  mercer.nix-alien = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        inputs.nix-alien.packages.${pkgs.system}.nix-alien
      ];
    };
  };
}
