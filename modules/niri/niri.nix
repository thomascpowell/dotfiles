{ config, ... }:

let
  inherit (config.flake) homeModules;
in
{
  flake.homeModules.niri =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      lock = "${lib.getExe config.programs.swaylock.package} -f";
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

      imports = [
        homeModules.grim
        homeModules.waybar
        homeModules.rofi
      ];

      xdg.configFile."niri" = {
        source = ./config;
        recursive = true;
      };
      services.polkit-gnome.enable = true;

      programs.swaylock = {
        enable = true;
        settings = {
          color = "000000";
          no-unlock-indicator = true;
        };
      };

      services.swayidle = {
        enable = true;
        events = {
          before-sleep = lock;
          lock = lock;
        };
        timeouts = [
          {
            timeout = 300;
            command = lock;
          }
          {
            timeout = 330;
            command = "${niri} msg action power-off-monitors";
          }
        ];
      };

      systemd.user.services.swaybg = {
        Unit = {
          Description = "Wallpaper";
          PartOf = [ "graphical-session.target" ];
          After = [ "graphical-session.target" ];
        };
        Service = {
          ExecStart = "${lib.getExe pkgs.swaybg} -m fill -i ${../../misc/wall/mountain.jpg}";
          Restart = "on-failure";
        };
        Install.WantedBy = [ "graphical-session.target" ];
      };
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
