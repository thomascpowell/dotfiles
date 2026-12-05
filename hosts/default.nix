{
  config,
  inputs,
  lib,
  ...
}:

let
  inherit (inputs)
    home-manager
    nix-darwin
    nixos-hardware
    nixpkgs
    ;
  hosts = config.hostModules;

  unfreePackages = [
    "claude-code"
    "antigravity-cli"
  ];

  allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) unfreePackages;

  unfreeModule = {
    nixpkgs.config.allowUnfreePredicate = allowUnfreePredicate;
  };

  homeManagerModule = {
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
  };

  mkNixos =
    name: extraModules:
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        unfreeModule
        hosts.${name}.system
        home-manager.nixosModules.home-manager
        homeManagerModule
        {
          home-manager.users.t = hosts.${name}.home;
        }
      ]
      ++ extraModules;
    };

  mkDarwin =
    name: extraModules:
    nix-darwin.lib.darwinSystem {
      modules = [
        { nixpkgs.hostPlatform = "aarch64-darwin"; }
        unfreeModule
        hosts.${name}.system
        home-manager.darwinModules.home-manager
        homeManagerModule
        {
          home-manager.users.t = hosts.${name}.home;
        }
      ]
      ++ extraModules;
    };
in

{
  imports = [
    ./box
    ./m2
    ./thinkpad
  ];

  options.hostModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.raw;
    default = { };
  };

  config = {
    flake.nixosConfigurations.box = mkNixos "box" [ ];

    flake.nixosConfigurations.thinkpad = mkNixos "thinkpad" [
      nixos-hardware.nixosModules.lenovo-thinkpad-x1-13th-gen
    ];

    flake.darwinConfigurations.m2 = mkDarwin "m2" [ ];
  };
}
