{
  flake.homeModules.swaylock = {
    programs.swaylock = {
      enable = true;
      settings = {
        color = "000000";
        no-unlock-indicator = true;
      };
    };
  };
}
