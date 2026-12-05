{
  flake.nixosModules.user =
    { pkgs, ... }:
    {
      users.users.t = {
        isNormalUser = true;
        description = "t";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
        shell = pkgs.zsh;
      };

      programs.zsh.enable = true;
    };

  flake.darwinModules.user = {
    system.primaryUser = "t";

    users.users.t = {
      name = "t";
      home = "/Users/t";
    };

    programs.zsh.enable = true;
  };
}
