{
  flake.homeModules.zsh = {
    home.sessionVariables.EDITOR = "nvim";
    home.sessionPath = [ "$HOME/.local/bin" ];

    programs.zsh = {
      enable = true;
      initContent = builtins.readFile ./config/.zshrc;
    };
  };
}
