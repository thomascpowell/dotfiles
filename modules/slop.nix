{ inputs, ... }:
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

      claudeCommands = lib.concatMap (cmd: [
        "Bash(${cmd})"
        "Bash(${cmd} *)"
      ]);

      agyCommands = map (cmd: "command(${cmd})");

      codexRules =
        decision:
        map (
          cmd:
          "prefix_rule(pattern = ${
            builtins.toJSON (lib.filter (s: s != "") (lib.splitString " " cmd))
          }, decision = ${builtins.toJSON decision})"
        );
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
            "grep"
            "cat"
            "ls"
          ];
          deny_command = [
            "sudo"
            "gh"
            "git push"
            "curl"
            "wget"
            "ssh"
            "scp"
          ];
        };

        programs.claude-code = {
          enable = true;
          package = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code;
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
              deny = claudeCommands permissions.deny_command ++ [ "Edit(//**/.git/**)" ];
              disableBypassPermissionsMode = "disable";
            };
            sandbox = {
              enabled = true;
              filesystem.denyWrite = [ ".git" ];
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

        programs.codex = {
          enable = true;
          package = pkgs.codex;
          mutableSettings = true;
          settings = {
            sandbox_mode = "workspace-write";
            check_for_update_on_startup = false;
            analytics.enabled = false;
            feedback.enabled = false;
          };
          rules.slop =
            lib.concatStringsSep "\n" (
              codexRules "allow" permissions.allow_command ++ codexRules "forbidden" permissions.deny_command
            )
            + "\n";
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
            enableTerminalSandbox = true;
            permissions = {
              allow = agyCommands permissions.allow_command ++ [
                "read_file(/nix/store)"
                "read_file(/nix/var/nix/profiles)"
                "read_file(/run/current-system)"
              ];
              deny = agyCommands permissions.deny_command;
            };
          };
        };
      };
    };
}
