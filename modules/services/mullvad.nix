{
  mercer.services.provides.vpn = {
    nixos =
      { pkgs, ... }:
      {
        services.mullvad-vpn.gui = {
          enable = true;
        };
      };
  };
}
