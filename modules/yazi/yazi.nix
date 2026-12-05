{
  flake.homeModules.yazi =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.yazi ];
      xdg.configFile."yazi" = {
        source = ./config;
        recursive = true;
      };
    };
}
