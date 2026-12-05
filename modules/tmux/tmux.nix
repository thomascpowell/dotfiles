{
  flake.homeModules.tmux =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.tmux ];
      xdg.configFile."tmux" = {
        source = ./config;
        recursive = true;
      };
    };
}
