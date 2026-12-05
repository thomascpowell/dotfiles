{
  flake.homeModules.fastfetch =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.fastfetch ];
      xdg.configFile."fastfetch" = {
        source = ./config;
        recursive = true;
      };
    };
}
