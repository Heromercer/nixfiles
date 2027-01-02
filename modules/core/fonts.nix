{
  den,
  lib,
  mercer,
  ...
}:
{
  den.schema.host.includes = [ mercer.fonts ];

  mercer.fonts = {
    nixos =
      { pkgs, ... }:
      {
        fonts = {
          packages = with pkgs; [
            roboto
            work-sans
            comic-neue
            source-sans
            comfortaa
            inter
            lato
            lexend
            jost
            dejavu_fonts
            noto-fonts
            noto-fonts-cjk-sans
            noto-fonts-color-emoji
            nerd-fonts.symbols-only
            nerd-fonts.fira-code
            nerd-fonts.meslo-lg
            openmoji-color
            twemoji-color-font
            jetbrains-mono
            maple-mono.NF
            maple-mono.NF-CN
          ];
        };
      };
  };
}
