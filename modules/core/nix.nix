{
  mercer,
  inputs,
  __findFile,
  ...
}:
{
  den.schema.host.includes = [ mercer.nix ];

  flake-file.inputs = {
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  mercer.nix = {
    includes = [
      <mercer/nix-alien>
    ];

    nixos = { pkgs, ... }: {
      imports = [ inputs.nix-index-database.nixosModules.default ];
      programs = {
        nix-index-database.comma.enable = true;
        nix-ld = {
          enable = true;
          libraries = with pkgs; [
            # icu
            # fontconfig.lib
            # libICE
            # libSM
            # libX11
            # freetype
            # exoat
            # nss
            # atk
            # cups
          ];
        };
      };

      nixpkgs.config = {
        allowUnfree = true;
        allowBroken = false;
      };

      nix = {
        settings = {
          auto-optimise-store = true;
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          trusted-users = [
            "root"
            "alec"
          ];
        };
      };

      environment.systemPackages = [ pkgs.nixfmt ];
    };
  };
}
