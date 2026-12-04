{
  flake.homeModules.mako =
    { config, ... }:
    let
      inherit (config.theme) colors fonts;
    in
    {
      services.mako = {
        enable = true;
        settings = {
          font = "${fonts.sans} 12";
          background-color = "${colors.bg}CC";
          text-color = colors.fg_muted;
          border-color = colors.border;
          border-size = 1;
          padding = "10";
          default-timeout = 5000;
        };
      };
    };
}
