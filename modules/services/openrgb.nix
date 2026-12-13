{
  mercer.services.provides.openrgb = {
    nixos = { pkgs, ... }: {
      services.hardware.openrgb = {
        enable = true;
        package = pkgs.openrgb-with-all-plugins;
        motherboard = "amd";
      };
    };
  };
}
