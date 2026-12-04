let
  term = cmd: "ghostty -e ${cmd}";
in
{
  flake.homeModules.waybar =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      inherit (config.theme) colors;
    in
    {

      home.packages = with pkgs; [
        bluetui
        wifitui
        pulsemixer
      ];

      programs.waybar = {
        enable = true;
        systemd.enable = true;

        settings.mainBar = {
          layer = "top";
          position = "bottom";
          height = 26;
          spacing = 14;
          modules-left = [
            "niri/workspaces"
          ];
          modules-center = [ ];
          modules-right = [
            "battery"
            "pulseaudio"
            "backlight"
            "bluetooth"
            "network"
            "clock"
          ];

          "niri/workspaces" = {
            format = "WS {index}";
            current-only = true;
          };

          battery = {
            format = "{capacity}";
            format-charging = "{capacity}+";
            format-plugged = "{capacity}+";
            states = {
              warning = 20;
              critical = 10;
            };
          };

          network = {
            format-wifi = "WIFI";
            format-ethernet = "ETH";
            format-linked = "";
            format-disconnected = "";
            format-disabled = "";
            tooltip-format = "{essid} {ifname} {ipaddr}";
            on-click = term (lib.getExe pkgs.wifitui);
          };

          bluetooth = {
            format = "";
            format-off = "";
            format-disabled = "";
            format-connected = "BTH";
            tooltip-format-connected = "{device_alias}";
            on-click = term (lib.getExe pkgs.bluetui);
          };

          pulseaudio = {
            format = "VOL {volume}";
            format-muted = "VOL MUTE";
            on-click = term (lib.getExe pkgs.pulsemixer);
            on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            scroll-step = 5;
          };

          backlight = {
            format = "DIS {percent}";
            scroll-step = 5;
          };

          "clock" = {
            format = "{:%I:%M}";
            tooltip = true;
            tooltip-format = "{:%m/%d}";
          };
        };

        style = ''
          @define-color theme_bg_color ${colors.bg};
          @define-color theme_fg_color ${colors.fg};
          @define-color theme_base_color ${colors.bg_base};
          @define-color theme_text_color ${colors.fg};
          @define-color theme_selected_bg_color ${colors.bg_selected};
          @define-color theme_selected_fg_color ${colors.fg};
          @define-color insensitive_bg_color ${colors.bg_alt};
          @define-color insensitive_fg_color ${colors.fg_muted};
          @define-color insensitive_base_color ${colors.bg_alt};

          @define-color red ${colors.red};
          @define-color green ${colors.green};
          @define-color yellow ${colors.orange};
          @define-color blue ${colors.blue};
          @define-color dim ${colors.gray4};

          ${builtins.readFile ./config/style.css}
        '';
      };
    };
}
