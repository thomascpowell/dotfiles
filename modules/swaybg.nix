{
  flake.homeModules.swaybg =
    { lib, pkgs, ... }:
    {
      systemd.user.services.swaybg = {
        Unit = {
          Description = "Wallpaper";
          PartOf = [ "graphical-session.target" ];
          After = [ "graphical-session.target" ];
        };
        Service = {
          ExecStart = "${lib.getExe pkgs.swaybg} -m fill -i ${../misc/wall/nix.png}";
          Restart = "on-failure";
        };
        Install.WantedBy = [ "graphical-session.target" ];
      };
    };
}
