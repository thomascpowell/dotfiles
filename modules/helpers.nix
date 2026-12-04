{
  flake.homeModules.helpers =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      home.packages =
        with pkgs;
        [
          nvd
          nix-output-monitor
          nh
          (writeShellScriptBin "ns" "nix shell nixpkgs#$1")
        ]
        ++ lib.optionals (!config.device.is_nixos) [
          (writeShellScriptBin "hms" "nh home switch ${lib.escapeShellArg config.device.dotfiles_path} --configuration ${lib.escapeShellArg config.device.hostname}")
        ]
        ++ lib.optionals config.device.is_nixos [
          (writeShellScriptBin "rhm" "systemctl restart home-manager-${lib.escapeShellArg config.home.username}.service")
          (writeShellScriptBin "nrs" "nh os switch ${lib.escapeShellArg config.device.dotfiles_path}#${config.device.hostname}")
        ];
    };
}
