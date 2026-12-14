{
  mercer.services.provides.syncthing = {
    nixos = { config, ... }: {
      sops.secrets =
        let
          sopsFile = ../../secrets.yaml;
        in
        {
          "syncthing/password" = { inherit sopsFile; };
        };
      services.syncthing = {
        enable = true;
        openDefaultPorts = true;
        user = "alec";
        configDir = "/home/alec/.config/syncthing";
        overrideDevices = true;
        overrideFolders = true;
        guiPasswordFile = config.sops.secrets."syncthing/password".path;
        settings = {
          gui.user = "alec";
          devices = {
            firelink.id = "GTWFITL-4NAASGI-TOJBKFS-322OHJV-F3DIIAS-TN4T32G-LIHHQY7-JQNXQA4";
            phone.id = "KD5AMPB-XV4DR2L-K26YKNU-FBTKDAY-XJDULAV-JTC5ODG-IWXZ67L-IENUDAR";
            tower.id = "TWNWEDJ-MPPYOEW-MR424LC-PQZIAUP-PLRPZNK-QMLK5XQ-FSPJN2J-HSN4QAT";
          };
          folders.org = {
            path = "/home/alec/Documents/org";
            devices = [
              "tower"
              "phone"
              "firelink"
            ];
            versioning = {
              type = "staggered";
              params = {
                cleanInterval = "3600";
                maxAge = "15768000";
              };
            };
          };
        };
      };
    };
  };
}
