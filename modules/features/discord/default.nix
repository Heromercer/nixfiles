{ inputs, ... }:
{
  flake-file.inputs = {
    nixcord = {
      url = "github:kaylorben/nixcord";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  mercer.discord = {
    homeManager = {
      imports = [
        inputs.nixcord.homeModules.nixcord
        ./themes/_tokyoNight.nix
        ./themes/_catppuccinMacchiato.nix
      ];
      programs.nixcord = {
        enable = true;
        discord = {
          enable = false;
        };
        vesktop = {
          enable = false;
        };
        equibop.enable = true;
        config = {
          frameless = true;
          autoUpdate = true;
          enabledThemes = [
            "tokyo-night.css"
          ];

          plugins = {
            webScreenShareFixes.enable = true;
            equibopStreamFixes.enable = true;
          };
        };
      };
    };
  };
}
