{ config, ... }:

let
  inherit (config.flake) homeModules nixosModules;
in

{
  hostModules.box.home = {
    imports = [
      homeModules.base
    ];

    device.hostname = "box";
    device.is_nixos = true;
    home.stateVersion = "26.05";
  };

  hostModules.box.system = {
    imports = [
      ./hardware-configuration.nix
      nixosModules.base
      nixosModules.docker
    ];

    networking.hostName = "box";
    system.stateVersion = "26.05";

    services.openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };

  };
}
