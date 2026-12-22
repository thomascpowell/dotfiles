{
  flake.homeModules.niri =
    {
      lib,
      pkgs,
      ...
    }:
    let
      niri = lib.getExe pkgs.niri;
    in
    {
      home.packages = with pkgs; [
        xwayland-satellite
        libnotify
        wl-clipboard
        brightnessctl
        playerctl
        (writeShellScriptBin "cb" "wl-copy")
        (writeShellScriptBin "niri_manage_output" ''
          selection=$(niri msg -j outputs | jq -r '.[] | [.name, (if .logical == null then "off" else "on" end)] | @tsv' | rofi -dmenu -p)
          [ -n "$selection" ] || exit 0
          output=$(printf '%s\n' "$selection" | cut -f1); state=$(printf '%s\n' "$selection" | cut -f2)
          [ "$state" = "on" ] && niri msg output "$output" off || niri msg output "$output" on
        '')
      ];

      xdg.configFile."niri" = {
        source = ./config;
        recursive = true;
      };
      services.polkit-gnome.enable = true;

      services.swayidle.timeouts = [
        {
          timeout = 330;
          command = "${niri} msg action power-off-monitors";
        }
      ];
    };

  flake.nixosModules.niri =
    { pkgs, ... }:
    {
      programs.niri.enable = true;
      programs.dconf.enable = true;
      systemd.user.services.niri.enableDefaultPath = false;

      services.upower.enable = true;

      xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
        config = {
          common.default = [ "gnome" ];
        };
      };
    };
}
