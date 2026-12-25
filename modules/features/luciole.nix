{ inputs, ... }: {
  flake-file.inputs = {
    luciole.url = "github:noctalia-dev/luciole";
  };

  mercer.luciole = {
    nixos = { pkgs, ... }: {
      imports = [ inputs.luciole.nixosModules.default ];

      services.gvfs.enable = true;

      programs.luciole.enable = true;

      xdg.portal = {
        extraPortals = [
          inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
        config.common = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [
            "luciole"
            "gtk"
          ];
        };
      };
    };

    homeManager = {
      imports = [ inputs.luciole.homeModules.default ];

      programs.luciole = {
        enable = true;
        settings = {
          browser = {
            view_mode = "grid";
            show_hidden = false;
          };
        };
      };
    };
  };
}
