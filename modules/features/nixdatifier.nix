{ inputs, ... }:
{
  flake-file.inputs = {
    nixdatifier = {
      url = "github:Muddyblack/nixdatifier";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  mercer.nixdatifier = {
    homeManager = {
      imports = [ inputs.nixdatifier.homeManagerModules.default ];

      programs.nixdatifier = {
        enable = true;
        autostart = true;
      };
    };
  };
}
