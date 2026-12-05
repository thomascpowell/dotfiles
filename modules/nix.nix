let
  features = [
    "nix-command"
    "flakes"
  ];

in
{
  flake.nixosModules.nix = {
    nix.settings.experimental-features = features;
  };

  flake.darwinModules.nix = {
    nix.settings.experimental-features = features;
  };
}
