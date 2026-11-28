{
  flake.homeModules.languages =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        go
        cargo
        rustc
        php
        nodejs_24
        typst
        rust-analyzer
        rustfmt
        basedpyright
        ruff
        typescript-language-server
        svelte-language-server
        vscode-langservers-extracted
        emmet-ls
        gopls
        lua-language-server
        clang-tools
        phpactor
        bash-language-server
        tinymist
        websocat
        nixd
        nixfmt
      ];
    };
}
