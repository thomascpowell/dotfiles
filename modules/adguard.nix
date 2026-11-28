{
  flake.nixosModules.adguard =
    { ... }:
    {
      services.adguardhome = {
        enable = true;
        host = "0.0.0.0";
        port = 3000;
        openFirewall = true;
      };

      networking.firewall = {
        allowedTCPPorts = [ 53 ];
        allowedUDPPorts = [ 53 ];
      };
    };
}
