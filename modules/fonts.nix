{
  flake.homeModules.fonts =
    {
      config,
      pkgs,
      ...
    }:
    let
      inherit (config.theme) fonts;
    in
    {
      home.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        inter
      ];

      home.file.".local/share/fonts/AppleColorEmoji.ttf".source = ../misc/emoji/emoji.ttf;

      fonts.fontconfig = {
        enable = true;
        defaultFonts = {
          serif = [
            fonts.sans
            fonts.emoji
          ];
          sansSerif = [
            fonts.sans
            fonts.emoji
          ];
          monospace = [
            fonts.mono
            fonts.emoji
          ];
          emoji = [ fonts.emoji ];
        };

        configFile.system-ui = {
          enable = true;
          priority = 52;
          settings.alias = {
            "@binding" = "same";
            family = "system-ui";
            prefer.family = config.fonts.fontconfig.defaultFonts.sansSerif;
          };
        };
      };
    };

  flake.darwinModules.fonts =
    { pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        inter
      ];
    };
}
