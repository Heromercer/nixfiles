{
  mercer.cursor = {
    homeManager =
      { pkgs, ... }:
      {
        home.pointerCursor = {
          enable = true;
          package = pkgs.catppuccin-cursors.latteLight;
          name = "catppuccin-latte-light-cursors";
          gtk.enable = true;
          x11.enable = true;
          size = 24;
        };
      };
  };
}
