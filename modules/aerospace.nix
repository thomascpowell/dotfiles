{
  flake.darwinModules.aerospace = {
    services.aerospace = {
      enable = true;
      settings = {
        gaps = {
          inner = {
            horizontal = 10;
            vertical = 10;
          };
          outer = {
            left = 10;
            bottom = 10;
            top = 10;
            right = 10;
          };
        };

        mode.main.binding = {
          alt = [
            "exec-and-forget open -a Ghostty"
            "mode main"
          ];
          alt-1 = "workspace 1";
          alt-2 = "workspace 2";
          alt-3 = "workspace 3";
          alt-4 = "workspace 4";
          alt-5 = "workspace 5";
          alt-shift-1 = "move-node-to-workspace 1";
          alt-shift-2 = "move-node-to-workspace 2";
          alt-shift-3 = "move-node-to-workspace 3";
          alt-shift-4 = "move-node-to-workspace 4";
          alt-shift-5 = "move-node-to-workspace 5";
          alt-shift-up = "move-workspace-to-monitor up";
          alt-shift-down = "move-workspace-to-monitor down";
          alt-h = "focus left";
          alt-j = "focus down";
          alt-k = "focus up";
          alt-l = "focus right";
          alt-minus = "resize smart -50";
          alt-equal = "resize smart +50";
          alt-shift-space = "layout floating tiling";
        };
      };
    };
  };
}
