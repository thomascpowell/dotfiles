{
  flake.homeModules.slop =
    {
      pkgs,
      config,
      lib,
      ...
    }:

    let
      permissions = config.slop.permissions;

      listOption = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [ ];
      };

      # claudeslop
      claudeCommands = lib.concatMap (cmd: [
        "Bash(${cmd})"
        "Bash(${cmd} *)"
      ]);

      # googleslop
      agyCommands = map (cmd: "command(${cmd})");
    in

    {
      options.slop.permissions = {
        allow_command = listOption;
        deny_command = listOption;
      };

      config = {
        slop.permissions = {
          allow_command = [
            "git diff"
            "git status"
            "nix flake check"
            "grep"
            "cat"
            "ls"
          ];
          deny_command = [
            "sudo"
            "gh"
            "git push"
            "git commit"
            "git add"
            "git rebase"
            "git merge"
            "curl"
            "wget"
            "ssh"
            "scp"
          ];
        };

        programs.claude-code = {
          enable = true;
          package = pkgs.claude-code;
          configDir = "${config.xdg.configHome}/claude";
          settings = {
            env = {
              CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY = "1";
              DISABLE_AUTOUPDATER = "1";
              DISABLE_ERROR_REPORTING = "1";
              DISABLE_INSTALLATION_CHECKS = "1";
              DISABLE_TELEMETRY = "1";
            };
            permissions = {
              allow = claudeCommands permissions.allow_command;
              deny = claudeCommands permissions.deny_command;
              disableBypassPermissionsMode = "disable";
            };
            spinnerVerbs = {
              mode = "replace";
              verbs = [
                "Slopping"
                "Tokenmaxxing"
                "Boondoggling"
              ];
            };
          };
        };

        home.packages = [ pkgs.antigravity-cli ];
        home.file.".gemini/antigravity-cli/settings.json" = {
          force = true;
          text = builtins.toJSON {
            agentMode = "auto";
            allowNonWorkspaceAccess = true;
            editorMode = "vim";
            notifications = true;
            vimInsertFirst = true;
            permissions = {
              allow = agyCommands permissions.allow_command;
              deny = agyCommands permissions.deny_command;
            };
          };
        };
      };
    };
}
