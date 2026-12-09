{
  inputs,
  ...
}:
{
  mercer.arr = {
    nixos =
      {
        config,
        inputs',
        lib,
        ...
      }:
      let
        fromRepo = inputs.nixflix.lib.jellyfinPlugins.fromRepo;
      in
      {
        sops.secrets =
          let
            sopsFile = ../../secrets.yaml;
          in
          {
            "nixflix/jellyfin/admin_password" = { inherit sopsFile; };
            "nixflix/jellyfin/api_key" = { inherit sopsFile; };
            "nixflix/seerr/api_key" = { inherit sopsFile; };
            "nixflix/sonarr/api_key" = { inherit sopsFile; };
            "nixflix/sonarr/password" = { inherit sopsFile; };
            "nixflix/sonarr/username" = { inherit sopsFile; };
            "nixflix/sonarr_anime/api_key" = { inherit sopsFile; };
            "nixflix/sonarr_anime/password" = { inherit sopsFile; };
            "nixflix/sonarr_anime/username" = { inherit sopsFile; };
            "nixflix/radarr/api_key" = { inherit sopsFile; };
            "nixflix/radarr/password" = { inherit sopsFile; };
            "nixflix/radarr/username" = { inherit sopsFile; };
            "nixflix/aurral/password" = { inherit sopsFile; };
            "nixflix/aurral/api_key" = { inherit sopsFile; };
            "nixflix/slskd/username" = { inherit sopsFile; };
            "nixflix/slskd/password" = { inherit sopsFile; };
            "nixflix/slskd/api_key" = { inherit sopsFile; };
            "nixflix/soulseek/username" = { inherit sopsFile; };
            "nixflix/soulseek/password" = { inherit sopsFile; };
            "nixflix/lidarr/api_key" = { inherit sopsFile; };
            "nixflix/lidarr/password" = { inherit sopsFile; };
            "nixflix/lidarr/username" = { inherit sopsFile; };
            "nixflix/navidrome/password" = { inherit sopsFile; };
            "nixflix/sabnzbd/api_key" = { inherit sopsFile; };
            "nixflix/sabnzbd/nzb_key" = { inherit sopsFile; };
            "nixflix/sabnzbd/password" = { inherit sopsFile; };
            "nixflix/sabnzbd/username" = { inherit sopsFile; };
            "nixflix/sabnzbd/eweka/username" = { inherit sopsFile; };
            "nixflix/sabnzbd/eweka/password" = { inherit sopsFile; };
            "nixflix/sabnzbd/newsgroupdirect/password" = { inherit sopsFile; };
            "nixflix/sabnzbd/newsgroupdirect/username" = { inherit sopsFile; };
            "nixflix/prowlarr/api_key" = { inherit sopsFile; };
            "nixflix/prowlarr/password" = { inherit sopsFile; };
            "nixflix/prowlarr/username" = { inherit sopsFile; };
            "nixflix/prowlarr/indexer_api_keys/NZBFinder" = { inherit sopsFile; };
            "nixflix/prowlarr/indexer_api_keys/NzbPlanet" = { inherit sopsFile; };
            "nixflix/prowlarr/indexer_api_keys/NZBgeek" = { inherit sopsFile; };
            "nixflix/prowlarr/indexer_api_keys/altHUB" = { inherit sopsFile; };
          };

        imports = [ inputs.nixflix.nixosModules.default ];

        systemd.services.seerr.environment.HOST = lib.mkForce "0.0.0.0";

        nixflix = {
          enable = true;
          mediaDir = "/data/media";
          stateDir = "/data/.state";
          mediaUsers = [ "alec" ];

          theme = {
            enable = true;
            name = "catppuccin-mocha";
          };

          recyclarr = {
            enable = true;
          };

          postgres.enable = true;

          flaresolverr.enable = true;

          sonarr = {
            enable = true;
            openFirewall = true;
            config = {
              apiKey._secret = config.sops.secrets."nixflix/sonarr/api_key".path;
              hostConfig.password._secret = config.sops.secrets."nixflix/sonarr/password".path;
              hostConfig.username._secret = config.sops.secrets."nixflix/sonarr/username".path;
              hostConfig.bindAddress = "192.168.0.4";
            };
          };

          sonarr-anime = {
            enable = true;
            openFirewall = true;
            config = {
              apiKey._secret = config.sops.secrets."nixflix/sonarr_anime/api_key".path;
              hostConfig.password._secret = config.sops.secrets."nixflix/sonarr_anime/password".path;
              hostConfig.username._secret = config.sops.secrets."nixflix/sonarr_anime/username".path;
              hostConfig.bindAddress = "192.168.0.4";
            };
          };

          radarr = {
            enable = true;
            openFirewall = true;
            config = {
              apiKey._secret = config.sops.secrets."nixflix/radarr/api_key".path;
              hostConfig.password._secret = config.sops.secrets."nixflix/radarr/password".path;
              hostConfig.username._secret = config.sops.secrets."nixflix/radarr/username".path;
              hostConfig.bindAddress = "192.168.0.4";
            };
          };

          aurral = {
            enable = true;
            apiKey._secret = config.sops.secrets."nixflix/aurral/api_key".path;
            settings.users.admin = {
              username = "admin";
              role = "admin";
              password._secret = config.sops.secrets."nixflix/aurral/password".path;
            };
          };

          slskd = {
            enable = true;
            vpn.enable = false;
            username._secret = config.sops.secrets."nixflix/slskd/username".path;
            password._secret = config.sops.secrets."nixflix/slskd/password".path;
            apiKey._secret = config.sops.secrets."nixflix/slskd/api_key".path;
            settings.soulseek = {
              username._secret = config.sops.secrets."nixflix/soulseek/username".path;
              password._secret = config.sops.secrets."nixflix/soulseek/password".path;
            };
          };

          lidarr = {
            enable = true;
            openFirewall = true;
            config = {
              apiKey._secret = config.sops.secrets."nixflix/lidarr/api_key".path;
              hostConfig.password._secret = config.sops.secrets."nixflix/lidarr/password".path;
              hostConfig.username._secret = config.sops.secrets."nixflix/lidarr/username".path;
              hostConfig.bindAddress = "192.168.0.4";
            };
          };

          navidrome = {
            enable = true;
            users = {
              "Alec" = {
                userName = "alec";
                isAdmin = true;
                password._secret = config.sops.secrets."nixflix/navidrome/password".path;
              };
            };
            settings = {
              Address = "100.74.74.58";
            };
          };

          jellyfin = {
            enable = true;
            openFirewall = true;
            apiKey._secret = config.sops.secrets."nixflix/jellyfin/api_key".path;
            users = {
              admin = {
                policy.isAdministrator = true;
                password._secret = config.sops.secrets."nixflix/jellyfin/admin_password".path;
              };
            };
            network = {
              localNetworkAddresses = [
                "192.168.0.4"
                "100.74.74.58"
              ];
            };
          };

          seerr = {
            enable = true;
            openFirewall = true;
            apiKey._secret = config.sops.secrets."nixflix/seerr/api_key".path;
            package = inputs'.nixpkgs-unstable.legacyPackages.seerr;
          };

          prowlarr = {
            enable = true;
            openFirewall = true;
            config = {
              apiKey._secret = config.sops.secrets."nixflix/prowlarr/api_key".path;
              hostConfig.password._secret = config.sops.secrets."nixflix/prowlarr/password".path;
              hostConfig.username._secret = config.sops.secrets."nixflix/prowlarr/username".path;
              hostConfig.bindAddress = "192.168.0.4";
              indexers = [
                # {
                #   name = "DrunkenSlug";
                #   apiKey._secret = config.sops.secrets."indexer-api-keys/DrunkenSlug".path;
                # }
                {
                  name = "NZBFinder";
                  apiKey._secret = config.sops.secrets."nixflix/prowlarr/indexer_api_keys/NZBFinder".path;
                }
                {
                  name = "NzbPlanet";
                  apiKey._secret = config.sops.secrets."nixflix/prowlarr/indexer_api_keys/NzbPlanet".path;
                }
                {
                  name = "NZBgeek";
                  apiKey._secret = config.sops.secrets."nixflix/prowlarr/indexer_api_keys/NZBgeek".path;
                }
                {
                  name = "altHUB";
                  apiKey._secret = config.sops.secrets."nixflix/prowlarr/indexer_api_keys/altHUB".path;
                }
              ];
            };
          };

          usenetClients.sabnzbd = {
            enable = true;
            openFirewall = true;

            settings = {
              misc = {
                host = "192.168.0.4";
                api_key._secret = config.sops.secrets."nixflix/sabnzbd/api_key".path;
                nzb_key._secret = config.sops.secrets."nixflix/sabnzbd/nzb_key".path;
                username._secret = config.sops.secrets."nixflix/sabnzbd/username".path;
                password._secret = config.sops.secrets."nixflix/sabnzbd/password".path;
              };

              servers = [
                {
                  name = "Eweka";
                  host = "sslreader.eweka.nl";
                  port = 563;
                  username._secret = config.sops.secrets."nixflix/sabnzbd/eweka/username".path;
                  password._secret = config.sops.secrets."nixflix/sabnzbd/eweka/password".path;
                  connections = 20;
                  ssl = true;
                  priority = 1;
                  optional = true;
                  retention = 3000;
                }
                {
                  name = "NewsgroupDirect";
                  host = "news.newsgroupdirect.com";
                  port = 563;
                  username._secret = config.sops.secrets."nixflix/sabnzbd/newsgroupdirect/username".path;
                  password._secret = config.sops.secrets."nixflix/sabnzbd/newsgroupdirect/password".path;
                  connections = 10;
                  ssl = true;
                  priority = 0;
                  backup = true;
                }
              ];
            };
          };

        };
      };
  };
}
