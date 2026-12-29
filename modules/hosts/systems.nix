{ __findFile, ... }:
{
  mercer = {
    desktop.includes = [
      <mercer/appimage>
      <mercer/audio>
      <mercer/bluetooth>
      <mercer/discord>
      <mercer/fastfetch>
      <mercer/gaming>
      <mercer/hardware>
      <mercer/imv>
      <mercer/mpv>
      <mercer/nixdatifier>
      <mercer/plymouth>
      <mercer/secrets>
      <mercer/nix-secrets>
      <mercer/services/mysql>
      <mercer/services/openrgb>
      <mercer/services/printing>
      <mercer/services/syncthing>
      <mercer/services/tailscale>
      <mercer/services/udisks>
      <mercer/services/vpn>
      <mercer/services/zfs>
      <mercer/xdg>
      <mercer/zathura>
    ];
    laptop.includes = [
      <mercer/appimage>
      <mercer/audio>
      <mercer/bluetooth>
      <mercer/discord>
      <mercer/fastfetch>
      <mercer/imv>
      <mercer/mpv>
      <mercer/secrets>
      <mercer/services/power-mngmt>
      <mercer/services/udisks>
      <mercer/xdg>
    ];
    server.includes = [
      <mercer/arr>
      <mercer/neovim>
      <mercer/secrets>
      <mercer/services/syncthing>
      <mercer/services/tailscale>
    ];
  };
}
