{
  flake.homeModules.sway =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.theme) colors fonts;
      mod = "Mod4";
      swaymsg = lib.getExe' pkgs.sway "swaymsg";
      jq = lib.getExe pkgs.jq;

      nextOutput = pkgs.writeShellScriptBin "sway_next_output" ''
        next=$(${swaymsg} -t get_outputs | ${jq} -r '
          map(select(.active)) | (map(.focused) | index(true)) as $i | .[($i + 1) % length].name')
        [ "$1" = "move" ] && ${swaymsg} "move container to output \"$next\""
        ${swaymsg} "focus output \"$next\""
      '';

      manageOutput = pkgs.writeShellScriptBin "sway_manage_output" ''
        selection=$(${swaymsg} -t get_outputs | ${jq} -r '.[] | [.name, (if .active then "on" else "off" end)] | @tsv' | rofi -dmenu)
        [ -n "$selection" ] || exit 0
        ${swaymsg} "output \"$(printf '%s\n' "$selection" | cut -f1)\" toggle"
      '';

      workspaceBinds = lib.mergeAttrsList (
        map (
          n:
          let
            ws = "workspace number ${toString n}";
          in
          {
            "${mod}+${toString n}" = ws;
            "${mod}+Shift+${toString n}" = "move container to ${ws}; ${ws}";
          }
        ) (lib.range 1 9)
      );

      lockedBinds = lib.mapAttrs' (key: cmd: lib.nameValuePair "--locked ${key}" "exec ${cmd}") {
        XF86AudioRaiseVolume = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        XF86AudioLowerVolume = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
        XF86AudioMute = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        XF86AudioMicMute = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        "${mod}+p" = "playerctl play-pause";
        "${mod}+s" = "playerctl next";
        XF86AudioPlay = "playerctl play-pause";
        XF86AudioPause = "playerctl play-pause";
        XF86AudioNext = "playerctl next";
        XF86AudioPrev = "playerctl previous";
        XF86MonBrightnessUp = "brightnessctl --class=backlight set +10%";
        XF86MonBrightnessDown = "brightnessctl --class=backlight set 10%-";
      };

      windowColors = text: {
        border = colors.gray4;
        childBorder = colors.gray4;
        indicator = colors.gray4;
        background = colors.bg;
        inherit text;
      };
    in
    {
      home.packages = with pkgs; [
        libnotify
        wl-clipboard
        brightnessctl
        playerctl
        (writeShellScriptBin "cb" "wl-copy")
        manageOutput
        adwaita-icon-theme
      ];

      services.polkit-gnome.enable = true;

      services.swayidle.timeouts = [
        {
          timeout = 330;
          command = ''${swaymsg} "output * power off"'';
          resumeCommand = ''${swaymsg} "output * power on"'';
        }
      ];

      wayland.windowManager.sway = {
        enable = true;

        config = {
          modifier = mod;
          bars = [ ];
          modes = { };

          fonts = {
            names = [ fonts.mono ];
            size = 11.0;
          };

          gaps.inner = 7;

          window = {
            border = 1;
            titlebar = false;
          };
          floating = {
            border = 1;
            titlebar = false;
          };

          colors = {
            focused = windowColors colors.fg;
            focusedInactive = windowColors colors.fg_muted;
            unfocused = windowColors colors.fg_muted;
            urgent = windowColors colors.red;
          };

          focus = {
            followMouse = "yes";
            mouseWarping = "container";
          };

          output."eDP-1".scale = "1.25";

          seat."*".xcursor_theme = "Adwaita 24";

          input = {
            "type:keyboard" = {
              xkb_layout = "us";
              xkb_options = "ctrl:nocaps";
              repeat_rate = "60";
            };
            "type:touchpad" = {
              tap = "disabled";
              dwt = "disabled";
              natural_scroll = "enabled";
              pointer_accel = "1";
              accel_profile = "flat";
              scroll_method = "two_finger";
            };
            "type:pointer" = {
              pointer_accel = "1";
              accel_profile = "flat";
            };
            "2:10:TPPS/2_Elan_TrackPoint" = {
              pointer_accel = "-0.1";
              accel_profile = "flat";
              scroll_method = "on_button_down";
            };
          };

          keybindings =
            workspaceBinds
            // lockedBinds
            // {
              "${mod}+Return" = "exec ghostty";
              "${mod}+n" = "exec librewolf";
              "${mod}+space" = "exec rofi -show drun";
              "${mod}+Escape" = "exec swaylock";
              "${mod}+e" = "exec emoji";
              "${mod}+a" = "exec unicode";
              "Print" = "exec screenshot";
              "--no-repeat ${mod}+q" = "kill";
              "${mod}+h" = "focus left";
              "${mod}+j" = "focus down";
              "${mod}+k" = "focus up";
              "${mod}+l" = "focus right";
              "${mod}+Shift+h" = "move left";
              "${mod}+Shift+j" = "move down";
              "${mod}+Shift+k" = "move up";
              "${mod}+Shift+l" = "move right";
              "${mod}+m" = "exec ${lib.getExe nextOutput}";
              "${mod}+Shift+m" = "exec ${lib.getExe nextOutput} move";
              "${mod}+minus" = "resize shrink width 10 ppt";
              "${mod}+equal" = "resize grow width 10 ppt";
              "${mod}+Shift+minus" = "resize shrink height 10 ppt";
              "${mod}+Shift+equal" = "resize grow height 10 ppt";
              "${mod}+f" = "fullscreen toggle";
              "${mod}+w" = "layout toggle tabbed split";
              "${mod}+Shift+space" = "floating toggle";
              "--inhibited ${mod}+Shift+Escape" = "seat - shortcuts_inhibitor toggle";
            };
        };
      };
    };

  flake.nixosModules.sway =
    { lib, ... }:
    {
      programs.sway = {
        enable = true;
        extraPackages = [ ];
      };
      services.upower.enable = true;
      systemd.user.targets.nixos-fake-graphical-session.enable = lib.mkForce false;
    };
}
