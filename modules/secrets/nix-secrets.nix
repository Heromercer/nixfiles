{ inputs, ... }: {
  flake-file.inputs = {
    nix-secrets.url = "github:unnamed-systems/nix-secrets";
  };

  mercer.nix-secrets = {
    nixos = {
      imports = [ inputs.nix-secrets.nixosModules.default ];

      security.nix-secrets = {
        enable = true;
        storage = ../secrets;
      };
    };
  };
}
