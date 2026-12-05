{
  flake.darwinModules.ghostty =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.ghostty-bin ];
    };

  flake.homeModules.ghostty =
    {
      lib,
      pkgs,
      ...
    }:
    {
      home.packages = lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.ghostty ];
      xdg.configFile."ghostty" = {
        source = ./config;
        recursive = true;
      };
    };
}
