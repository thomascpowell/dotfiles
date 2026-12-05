{
  flake.nixosModules.docker =
    { ... }:
    {
      virtualisation.docker.rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };

  flake.darwinModules.docker =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        colima
        docker-client
        docker-compose
      ];
    };
}
