{
  flake.homeModules.imv =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.imv ];
      xdg.configFile."imv" = {
        source = ./config;
        recursive = true;
      };
    };
}
