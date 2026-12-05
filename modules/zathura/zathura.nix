{
  flake.homeModules.zathura =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.zathura ];
      xdg.configFile."zathura" = {
        source = ./config;
        recursive = true;
      };
    };
}
