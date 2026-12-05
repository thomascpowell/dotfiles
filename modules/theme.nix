{
  flake.homeModules.theme =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      c = config.theme.colors;
      f = config.theme.fonts;

      strOpt =
        default:
        lib.mkOption {
          type = lib.types.str;
          inherit default;
        };

      gtk3Css = ''
        @define-color theme_bg_color ${c.bg};
        @define-color theme_fg_color ${c.fg};
        @define-color theme_base_color ${c.bg_base};
        @define-color theme_text_color ${c.fg};
        @define-color theme_selected_bg_color ${c.bg_selected};
        @define-color theme_selected_fg_color ${c.fg};
        @define-color insensitive_bg_color ${c.bg_alt};
        @define-color insensitive_fg_color ${c.fg_muted};
        @define-color insensitive_base_color ${c.bg_alt};
        @define-color borders rgba(221, 221, 221, 0.14);
        @define-color unfocused_borders rgba(221, 221, 221, 0.08);
        @define-color warning_color ${c.warning};
        @define-color error_color ${c.error};
        @define-color success_color ${c.success};

        * {
          color: @theme_fg_color;
          caret-color: ${c.accent};
          -gtk-icon-style: symbolic;
          -gtk-icon-shadow: none;
        }

        window,
        .background,
        .csd {
          background-color: @theme_bg_color;
          color: @theme_fg_color;
        }

        headerbar,
        .titlebar,
        toolbar,
        menubar {
          background-color: ${c.bg_base};
          color: @theme_fg_color;
          border-color: @borders;
          box-shadow: none;
        }

        .view,
        textview text,
        entry,
        spinbutton,
        list,
        treeview,
        iconview,
        placessidebar,
        notebook > stack {
          background-color: @theme_base_color;
          color: @theme_text_color;
        }

        button,
        combobox button,
        spinbutton button {
          background-image: none;
          background-color: ${c.bg_base};
          color: @theme_fg_color;
          border-color: @borders;
          box-shadow: none;
        }

        button:hover,
        combobox button:hover,
        spinbutton button:hover,
        row:hover,
        menuitem:hover {
          background-image: none;
          background-color: ${c.bg_selected};
          color: @theme_selected_fg_color;
          border-color: @borders;
        }

        button:active,
        button:checked,
        row:selected,
        treeview.view:selected,
        iconview:selected,
        menuitem:checked {
          background-image: none;
          background-color: @theme_selected_bg_color;
          color: @theme_selected_fg_color;
        }

        entry:focus,
        textview:focus,
        button:focus {
          border-color: ${c.accent};
          box-shadow: inset 0 0 0 1px ${c.accent};
        }

        menu,
        menuitem,
        popover,
        popover contents,
        tooltip {
          background-color: ${c.bg_base};
          color: @theme_fg_color;
          border-color: @borders;
        }

        separator,
        frame,
        scrolledwindow {
          border-color: @borders;
        }

        scrollbar trough,
        scale trough,
        progressbar trough {
          background-color: ${c.bg};
          border-color: @borders;
        }

        scrollbar slider,
        scale highlight,
        progressbar progress {
          background-color: ${c.bg_selected};
          border-color: ${c.bg_selected};
        }

        scrollbar slider:hover,
        scale highlight:focus {
          background-color: ${c.accent};
          border-color: ${c.accent};
        }

        check,
        radio {
          background-image: none;
          background-color: ${c.bg_base};
          color: @theme_fg_color;
          border: 1px solid @borders;
          box-shadow: none;
        }

        check:checked,
        radio:checked,
        check:indeterminate,
        radio:indeterminate {
          background-color: ${c.bg_selected};
          color: ${c.accent};
          border-color: ${c.accent};
        }

        switch {
          background-color: ${c.bg};
          border-color: @borders;
        }

        switch slider {
          background-color: ${c.fg};
        }

        switch:checked {
          background-color: ${c.bg_selected};
          border-color: ${c.accent};
        }

        switch:disabled,
        button:disabled,
        entry:disabled,
        label:disabled {
          background-color: @insensitive_bg_color;
          color: @insensitive_fg_color;
          border-color: @unfocused_borders;
        }

        selection {
          background-color: @theme_selected_bg_color;
          color: @theme_selected_fg_color;
        }

        rubberband {
          background-color: rgba(112, 128, 144, 0.25);
          border-color: ${c.accent};
        }
      '';

      gtk3Index = pkgs.writeText "ll-index.theme" ''
        [Desktop Entry]
        Type=X-GNOME-Metatheme
        Name=ll
        Comment=ll

        [X-GNOME-Metatheme]
        GtkTheme=ll
        IconTheme=Adwaita
        CursorTheme=Adwaita
      '';

      gtk3CssFile = pkgs.writeText "ll-gtk3.css" gtk3Css;

      llGtk3Theme = pkgs.runCommand "ll-gtk3-theme-1" { } ''
        theme_dir=$out/share/themes/ll
        mkdir -p "$theme_dir/gtk-3.0" "$theme_dir/gtk-3.20"
        install -Dm644 ${gtk3Index} "$theme_dir/index.theme"
        install -Dm644 ${gtk3CssFile} "$theme_dir/gtk-3.0/gtk.css"
        install -Dm644 ${gtk3CssFile} "$theme_dir/gtk-3.20/gtk.css"
      '';

      gtk4Vars = {
        accent_bg_color = c.accent;
        accent_fg_color = c.bg;
        accent_color = c.accent_light;
        destructive_bg_color = c.error;
        destructive_fg_color = c.fg;
        success_bg_color = c.accent;
        success_fg_color = c.bg;
        warning_bg_color = c.fg_muted;
        warning_fg_color = c.bg;
        error_bg_color = c.error;
        error_fg_color = c.fg;
        window_bg_color = c.bg;
        window_fg_color = c.fg;
        view_bg_color = c.bg_base;
        view_fg_color = c.fg;
        headerbar_bg_color = c.bg_alt;
        headerbar_fg_color = c.fg;
        headerbar_border_color = c.border;
        headerbar_shade_color = "rgba(0, 0, 0, 0.25)";
        headerbar_darker_shade_color = "rgba(0, 0, 0, 0.45)";
        card_bg_color = c.bg_elevated;
        card_fg_color = c.fg;
        card_shade_color = "rgba(0, 0, 0, 0.22)";
        dialog_bg_color = c.bg_alt;
        dialog_fg_color = c.fg;
        popover_bg_color = c.bg_elevated;
        popover_fg_color = c.fg;
        popover_shade_color = "rgba(0, 0, 0, 0.25)";
        sidebar_bg_color = c.bg_sidebar;
        sidebar_fg_color = c.fg;
        sidebar_border_color = c.border;
        sidebar_shade_color = "rgba(0, 0, 0, 0.25)";
        secondary_sidebar_bg_color = c.bg_alt;
        secondary_sidebar_fg_color = c.fg;
        secondary_sidebar_border_color = c.border;
        secondary_sidebar_shade_color = "rgba(0, 0, 0, 0.25)";
        thumbnail_bg_color = c.bg_elevated;
        thumbnail_fg_color = c.fg;
        shade_color = "rgba(0, 0, 0, 0.25)";
        scrollbar_outline_color = "rgba(221, 221, 221, 0.25)";
      };

      gtk4Css = ''
        :root {
        ${lib.concatStringsSep "\n" (
          lib.mapAttrsToList (k: v: "  --${lib.replaceStrings [ "_" ] [ "-" ] k}: ${v};") gtk4Vars
        )}
        }

        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "@define-color ${k} ${v};") gtk4Vars)}

        * {
          font-weight: 400;
        }
      '';
    in
    {
      options.theme = {
        colors = {
          # lackluster palette
          black = strOpt "#000000";
          gray1 = strOpt "#080808";
          gray2 = strOpt "#191919";
          gray3 = strOpt "#2A2A2A";
          gray4 = strOpt "#444444";
          gray5 = strOpt "#555555";
          gray6 = strOpt "#7a7a7a";
          gray7 = strOpt "#aaaaaa";
          gray8 = strOpt "#cccccc";
          gray9 = strOpt "#DDDDDD";

          lack = strOpt "#708090";
          luster = strOpt "#deeeed";
          orange = strOpt "#ffaa88";
          green = strOpt "#789978";
          blue = strOpt "#7788AA";
          red = strOpt "#D70000";

          # ui surfaces and roles
          bg = strOpt "#0A0A0A";
          bg_sidebar = strOpt "#121212";
          bg_alt = strOpt "#151515";
          bg_base = strOpt c.gray2;
          bg_elevated = strOpt "#202020";
          bg_selected = strOpt c.gray3;
          border = strOpt c.gray3;

          fg = strOpt c.gray9;
          fg_muted = strOpt "#a8a8a8";

          accent = strOpt c.lack;
          accent_light = strOpt "#9aaaae";
          error = strOpt "#a90000";
          warning = strOpt "#a9a900";
          success = strOpt "#00a900";
        };

        fonts = {
          sans = strOpt "Inter";
          mono = strOpt "JetBrainsMono Nerd Font Mono";
          emoji = strOpt "Apple Color Emoji";
          ui = strOpt "system-ui";
        };
      };

      config = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        gtk = {
          enable = true;
          theme = {
            name = "ll";
            package = llGtk3Theme;
          };
          font = {
            name = f.ui;
            size = 10;
          };
          iconTheme.name = "Adwaita";
          cursorTheme = {
            name = "Adwaita";
            size = 24;
          };
          colorScheme = "dark";

          gtk3.extraConfig = {
            gtk-toolbar-style = "GTK_TOOLBAR_ICONS";
            gtk-toolbar-icon-size = "GTK_ICON_SIZE_LARGE_TOOLBAR";
            gtk-button-images = 0;
            gtk-menu-images = 0;
            gtk-xft-antialias = 1;
            gtk-xft-hinting = 1;
            gtk-xft-hintstyle = "hintslight";
            gtk-xft-rgba = "rgb";
            gtk-enable-event-sounds = false;
            gtk-enable-input-feedback-sounds = false;
            gtk-error-bell = false;
          };

          gtk4 = {
            extraConfig = {
              gtk-enable-event-sounds = false;
              gtk-enable-input-feedback-sounds = false;
              gtk-error-bell = false;
            };
            extraCss = gtk4Css;
          };
        };
      };
    };
}
