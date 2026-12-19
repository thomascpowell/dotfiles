{
  flake.homeModules.vesktop =
    { config, ... }:
    let
      inherit (config.theme) colors;
    in
    {
      programs.vesktop = {
        enable = true;
        settings = {
          appBadge = false;
          checkUpdates = false;
          arRPC = false;
          customTitleBar = false;
          disableMinSize = true;
          minimizeToTray = false;
          tray = false;
          staticTitle = true;
          hardwareAcceleration = true;
          discordBranch = "stable";

          splashTheming = true;
          splashBackground = colors.bg;
          splashColor = colors.fg;
          enableSplashScreen = false;
        };
        mutableSettings = true;
      };
    };
}
