{ config, ... }:

let
  inherit (config.flake) darwinModules homeModules;
in

{
  hostModules.m2.home = {
    imports = [
      homeModules.base
      homeModules.theme
      homeModules.ghostty
      homeModules.mpv
      homeModules.vesktop
      homeModules.slop
      homeModules.languages
      homeModules.cli
    ];

    device.hostname = "m2";
    device.is_darwin = true;

    home.stateVersion = "26.05";
  };

  hostModules.m2.system = {
    imports = [
      darwinModules.nix
      darwinModules.user
      darwinModules.desktop
      darwinModules.docker
      darwinModules.fprint
    ];

    networking.hostName = "m2";
    networking.computerName = "m2";
    networking.localHostName = "m2";

    system.stateVersion = 6;
  };
}
