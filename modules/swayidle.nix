{
  flake.homeModules.swayidle =
    { config, lib, ... }:
    let
      lock = "${lib.getExe config.programs.swaylock.package} -f";
    in
    {
      services.swayidle = {
        enable = true;
        events = {
          before-sleep = lock;
          lock = lock;
        };
        timeouts = [
          {
            timeout = 300;
            command = lock;
          }
        ];
      };
    };
}
