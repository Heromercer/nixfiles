{
  mercer,
  ...
}:
{
  den.schema.user.includes = [ mercer.fish ];

  mercer.fish = {
    includes = [
      mercer.bat
      mercer.eza
    ];
    homeManager =
      { pkgs, ... }:
      {
        programs.fish = {
          enable = true;

          interactiveShellInit = ''
            set fish_greeting
          '';

          shellAliases = {
            nhs = "nix run /home/alec/.nixfiles#write-flake && nh os switch";
            nhsu = "nix run /home/alec/.nixfiles#write-flake && nh os switch -u";
            nhc = "nh clean all --keep 10 --ask";
            check = "sudo nix flake check --no-build";
            nht = "nix run /home/alec/.nixfiles#write-flake && sudo nixos-rebuild test --flake /home/alec/.nixfiles";
            nf = "cd .nixfiles && nvim";
            rebuild-tower = "nixos-rebuild switch --flake .#tower --target-host alec@192.168.0.4 --sudo --ask-sudo-password";
            man = "batman";
            grep = "batgrep";
            watch = "batwatch";
            diff = "batdiff";
            ls = "eza";
          };
        };

        home.packages = with pkgs; [
          fishPlugins.tide
        ];
      };
  };
}
