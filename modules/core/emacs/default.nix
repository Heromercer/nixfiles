{
  inputs,
  mercer,
  ...
}:
{
  den.schema.user.includes = [ mercer.emacs ];

  flake-file.inputs = {
    nix-doom-emacs-unstraightened.url = "github:marienz/nix-doom-emacs-unstraightened";
  };

  mercer.emacs = {

    homeManager =
      { pkgs, ... }:
      {
        imports = [ inputs.nix-doom-emacs-unstraightened.homeModule ];

        programs.fd.enable = true;
        programs.ripgrep.enable = true;

        programs.doom-emacs = {
          enable = true;
          provideEmacs = true;
          doomDir = ./doom.d;
          emacs = pkgs.emacs-pgtk;

          experimentalFetchTree = true;
        };

        home.packages = with pkgs; [
          # packages for dirvish
          imagemagick
          poppler
          ffmpegthumbnailer
          mediainfo
          vips
          # pakcage for spelling checks
          ispell
          hunspell
          hunspellDicts.all
          # package for grammar
          languagetool
          # lsps
          nil
          yaml-language-server
          # dictionary support
          wordnet
        ];
      };
  };
}
