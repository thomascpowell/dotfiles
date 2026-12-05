{
  flake.darwinModules.macos = {
    system.keyboard = {
      enableKeyMapping = true;
      remapCapsLockToControl = true;
    };

    system.defaults = {
      dock = {
        autohide = true;
        showhidden = true;
        show-recents = false;
        launchanim = false;
        expose-animation-duration = 0.1;
        expose-group-apps = true;
        mru-spaces = false;
      };

      loginwindow = {
        DisableConsoleAccess = true;
        GuestEnabled = false;
      };

      SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;

      CustomUserPreferences."com.apple.AdLib" = {
        allowApplePersonalizedAdvertising = false;
        allowIdentifierForAdvertising = false;
        forceLimitAdTracking = true;
        personalizedAdsMigrated = false;
      };

      universalaccess.reduceMotion = true;

      NSGlobalDomain = {
        AppleInterfaceStyle = "Dark";
        ApplePressAndHoldEnabled = false;
        AppleShowAllExtensions = true;
        InitialKeyRepeat = 15;
        KeyRepeat = 2;
        NSAutomaticWindowAnimationsEnabled = false;
        "com.apple.swipescrolldirection" = true;
      };

      finder = {
        AppleShowAllExtensions = true;
        CreateDesktop = false;
        FXPreferredViewStyle = "Nlsv";
        ShowPathbar = true;
      };

      screencapture = {
        disable-shadow = true;
        location = "~/Downloads";
      };

      spaces.spans-displays = false;

      WindowManager = {
        EnableStandardClickToShowDesktop = false;
        EnableTiledWindowMargins = false;
      };

      CustomUserPreferences = {
        NSGlobalDomain = {
          NSWindowResizeTime = 0.001;
        };
        "com.apple.finder" = {
          DisableAllAnimations = true;
        };
      };
    };
  };
}
