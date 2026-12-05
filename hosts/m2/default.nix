{ config, ... }:

let
  inherit (config.flake) darwinModules homeModules;
in

{
  hostModules.m2.home =
    { config, ... }:
    {
      imports = [
        homeModules.base
        homeModules.theme
        homeModules.ghostty
        homeModules.mpv
        homeModules.vesktop
        homeModules.slop
      ];

      device.hostname = "m2";
      device.is_darwin = true;

      home.sessionVariables.DOCKER_HOST = "unix:/${config.home.homeDirectory}/.colima/default/docker.sock";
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
