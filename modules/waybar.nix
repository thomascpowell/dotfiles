{
  flake.homeModules.waybar =
    {
      config,
      pkgs,
      ...
    }:
    let
      inherit (config.theme) colors fonts;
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
            "sway/workspaces"
          ];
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

          "sway/workspaces" = {
            format = "WS {index}";
            current-only = true;
          };

          battery = {
            format = "{capacity}";
            format-charging = "{capacity}+";
            format-plugged = "{capacity}+";
            states = {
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
          };

          bluetooth = {
            format = "";
            format-off = "";
            format-disabled = "";
            format-connected = "BTH";
            tooltip-format-connected = "{device_alias}";
          };

          pulseaudio = {
            format = "VOL {volume}";
            format-muted = "VOL MUTE";
            on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            scroll-step = 5;
          };

          backlight = {
            format = "DIS {percent}";
            scroll-step = 5;
          };

          clock = {
            format = "{:%I:%M}";
            tooltip-format = "{:%m/%d}";
          };
        };

        style = ''
          * {
            font-family: "${fonts.mono}", monospace;
            font-size: 16px;
            min-height: 0;
            border: none;
            border-radius: 0;
            color: ${colors.fg_muted};
          }

          window#waybar {
            background: transparent;
          }

          tooltip {
            background: ${colors.bg_base};
          }

          tooltip label {
            color: ${colors.fg};
          }

          #workspaces {
            padding-left: 2px;
          }

          #workspaces button {
            padding: 0 6px;
            background: transparent;
            box-shadow: none;
          }

          #workspaces button label {
            color: inherit;
          }

          #workspaces button.urgent,
          #battery.critical {
            color: ${colors.red};
          }

          #clock {
            padding-right: 8px;
          }
        '';
      };
    };
}
