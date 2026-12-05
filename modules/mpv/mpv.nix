{
  flake.homeModules.mpv =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.mpv-unwrapped ];
      xdg.configFile."mpv" = {
        source = ./config;
        recursive = true;
      };
    };
}
