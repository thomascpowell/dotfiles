{
  flake.homeModules.rofi =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.theme) colors fonts;
    in
    {
      home.packages = with pkgs; [
        rofi

        (writeShellScriptBin "emoji" ''
          #!/bin/sh

          tail -n +3 ${lib.escapeShellArg "${config.device.dotfiles_path}/misc/emoji/emoji_list"} | rofi -case-smart -sorting-method fzf -dmenu | awk '{print $1}' | tr -d '\n' | cb
        '')

        (writeShellScriptBin "unicode" ''
          #!/bin/sh

          awk -F';' '{print $1 " " $2}' <<'EOF' | rofi -case-smart -sorting-method fzf -dmenu | awk '{print $1}' | tr -d '\n' | cb
          á; a
          é; e
          í; i
          ó; o
          ú; u
          ñ; n
          ë; e
          ≈; approx ~=
          ₀; sub 0
          ₁; sub 1
          ₂; sub 2
          ₃; sub 3
          ₄; sub 4
          ₅; sub 5
          ₆; sub 6
          ₇; sub 7
          ₈; sub 8
          ₉; sub 9
          ₐ; sub a
          ₑ; sub e
          ₕ; sub h
          ᵢ; sub i
          ⱼ; sub j
          ₖ; sub k
          ₗ; sub l
          ₘ; sub m
          ₙ; sub n
          ₒ; sub o
          ₚ; sub p
          ᵣ; sub r
          ₛ; sub s
          ₜ; sub t
          ᵤ; sub u
          ᵥ; sub v
          ₓ; sub x
          ⁰; sup 0
          ¹; sup 1
          ²; sup 2
          ³; sup 3
          ⁴; sup 4
          ⁵; sup 5
          ⁶; sup 6
          ⁷; sup 7
          ⁸; sup 8
          ⁹; sup 9
          ⁺; sup +
          ⁻; sup -
          ⁿ; sup n
          →; arrow right ->
          ←; arrow left <-
          ↔; arrow both <->
          ⇒; arrow implies =>
          ⇔; arrow iff <=>
          ↑; arrow up
          ↓; arrow down
          α; alpha
          β; beta
          γ; gamma
          δ; delta
          ε; epsilon
          θ; theta
          λ; lambda
          μ; mu
          π; pi
          σ; sigma
          φ; phi
          ω; omega
          Ω; Omega
          €; euro
          £; pound
          ¥; yen
          ©; copyright
          ™; trademark
          ✓; check tick
          ✗; cross
          EOF
        '')
      ];

      xdg.configFile."rofi/theme.rasi".text = ''
        * {
          y-offset: 0;
          width: ${toString (config.device.dpi * 6)};
          items: 5;
          lack: ${colors.lack};
          luster: ${colors.luster};
          orange: ${colors.orange};
          green: ${colors.green};
          blue: ${colors.blue};
          red: ${colors.red};
          black: ${colors.black};
          gray1: ${colors.gray1};
          gray2: ${colors.gray2};
          gray3: ${colors.gray3};
          gray4: ${colors.gray4};
          gray5: ${colors.gray5};
          gray6: ${colors.gray6};
          gray7: ${colors.gray7};
          gray8: ${colors.gray8};
          gray9: ${colors.gray9};
        }

        * {
          font: "${fonts.ui} 18";
          border-radius: 5px;
          background-color: transparent;
          text-color: @gray9;
          margin: 0px;
          padding: 0px;
          spacing: 0px;
        }

        window {
          background-color: @gray2;
          y-offset: @y-offset;
          width: @width;
          border-radius: 10px;
        }

        mainbox {
          padding: 10px;
        }

        inputbar {
          background-color: @gray3;
          padding: 8px 16px;
          spacing: 16px;
          children: [ entry ];
        }

        prompt {
          text-color: @gray6;
        }

        entry {
          placeholder: "";
          placeholder-color: @gray5;
        }

        message {
          margin: 16px 0 0;
          background-color: @gray2;
        }

        textbox {
          padding: 8px 24px;
        }

        listview {
          background-color:transparent;
          // scrollbar: true;
          scrollbar-width: 5;
          margin: 10px 0 0;
          columns: 1;
          lines: @items;
          dynamic: true;
          fixed-height: false;
        }

        scrollbar {
          background-color: @gray3;
          handle-width: 10px;
          handle-color: @gray5;
          margin: 0px 0px 0px 10px;
        }

        element {
          padding: 8px 16px;
          spacing: 8px;
        }

        element-icon {
          size: 1em;
          vertical-align: 0.5;
        }

        element-text {
          text-color: @gray6;
        }
        element selected normal, element selected active {
          background-color: @gray9;
          text-color: @gray1;
        }

        element-text {
          highlight: none;
        }

        element-text selected {
          text-color: @gray1;
        }
      '';

      xdg.configFile."rofi/config.rasi".text = ''
        configuration {
          modi: "drun,run,window";
          show-icons: false;
          dpi: ${toString config.device.dpi};
        }
        @theme "theme"
      '';
    };
}
