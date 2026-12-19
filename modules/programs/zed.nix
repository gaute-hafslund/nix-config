{
  flake.modules.homeManager.zed =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      zedSettings = {
        vim_mode = true;
        relative_line_numbers = true;
        cursor_blink = false;

        base_keymap = "VSCode";

        buffer_font_family = config.profile.appearance.fonts.monospace.family;
        buffer_font_size = config.profile.appearance.fonts.monospace.size;
        ui_font_family = config.profile.appearance.fonts.ui.family;
        ui_font_size = config.profile.appearance.fonts.ui.size;

        terminal = {
          shell.program = "${pkgs.zsh}/bin/zsh";
          font_family = config.profile.appearance.fonts.terminal.family;
          font_size = config.profile.appearance.fonts.terminal.size.darwin;
        };

        format_on_save = "on";
        tab_size = 2;
        soft_wrap = "editor_width";
        show_whitespaces = "selection";
        remove_trailing_whitespace_on_save = true;
        ensure_final_newline_on_save = true;

        telemetry = {
          metrics = false;
          diagnostics = false;
        };

        reliability = {
          hang_detection = false;
        };

        autosave = "off";
        restore_on_startup = "last_session";

        diagnostics = {
          include_warnings = true;
          inline = {
            enabled = true;
            update_debounce_ms = 250;
          };
        };

        lsp = {
          gopls = {
            initialization_options = {
              gofumpt = true;
              usePlaceholders = true;
              completeUnimported = true;
              staticcheck = true;
              hints = {
                assignVariableTypes = true;
                compositeLiteralFields = true;
                constantValues = true;
                parameterNames = true;
                rangeVariableTypes = true;
              };
              analyses = {
                fieldalignment = true;
                nilness = true;
                shadow = true;
                unusedparams = true;
                unusedwrite = true;
              };
            };
          };

          yaml-language-server = {
            settings.yaml.keyOrdering = false;
          };

          nixd = {
            initialization_options = {
              formatting.command = [ "nixfmt" ];
              nixpkgs.expr = "import <nixpkgs> {}";
            };
          };
        };

        languages = {
          Go = {
            tab_size = 4;
            hard_tabs = true;
            formatter = [
              {
                external = {
                  command = "goimports";
                  arguments = [
                    "-local"
                    "github.com/HafslundEcoVannkraft,github.com/hafslundkraft"
                  ];
                };
              }
              { external.command = "gofumpt"; }
              {
                external = {
                  command = "golines";
                  arguments = [
                    "--max-len=120"
                    "--base-formatter=gofumpt"
                  ];
                };
              }
            ];
            code_actions_on_format = {
              "source.organizeImports" = true;
            };
          };

          Nix.formatter.external.command = "nixfmt";
          Python.formatter.external = {
            command = "ruff";
            arguments = [ "format" "-" ];
          };
          Shell.formatter.external = {
            command = "shfmt";
            arguments = [ "-i" "2" "-" ];
          };
          Lua.formatter.external.command = "stylua";
          Terraform.formatter.external = {
            command = "tofu";
            arguments = [ "fmt" "-" ];
          };
          JSON.formatter.external = {
            command = "prettier";
            arguments = [ "--parser" "json" ];
          };
          YAML.formatter.external = {
            command = "prettier";
            arguments = [ "--parser" "yaml" ];
          };
          Markdown.formatter.external = {
            command = "prettier";
            arguments = [ "--parser" "markdown" ];
          };
        };

        assistant = {
          enabled = true;
          version = "2";
        };
      };

      zedKeymaps = [
        {
          context = "Editor && vim_mode == normal";
          bindings = {
            "space f f" = "file_finder::Toggle";
            "space f g" = "project_search::ToggleFocus";
            "space e" = "project_panel::ToggleFocus";
            "space g" = "git_panel::ToggleFocus";
            "space x x" = "diagnostics::Deploy";
            "[ d" = "editor::GoToPreviousDiagnostic";
            "] d" = "editor::GoToDiagnostic";
            "g d" = "editor::GoToDefinition";
            "g r" = "editor::FindAllReferences";
            "K" = "editor::Hover";
          };
        }
      ];

      zedTasks = [
        {
          label = "go: make lint";
          command = "make lint";
          use_new_terminal = false;
          allow_concurrent_runs = false;
          reveal = "always";
        }
        {
          label = "go: make lint-fix";
          command = "make lint-fix";
          use_new_terminal = false;
          allow_concurrent_runs = false;
          reveal = "always";
        }
        {
          label = "go: test current package";
          command = "go test -v ./...";
          cwd = "$ZED_DIRNAME";
          reveal = "always";
        }
      ];
    in
    {
      programs.zed-editor = {
        enable = true;
        userSettings = zedSettings;
        userKeymaps = zedKeymaps;
        userTasks = zedTasks;
      };

      home.packages = with pkgs; [
        # Zed ships two binaries: the GUI app (Contents/MacOS/zed) and a CLI
        # launcher (Contents/MacOS/cli, exposed as `zeditor`). Only the CLI can
        # hand paths to an already-running instance; invoking the GUI binary
        # directly just does a single-instance handshake and drops its argv.
        (writeShellScriptBin "zed" ''
          exec ${lib.getExe' zed-editor "zeditor"} "$@"
        '')

        gopls
        (lib.lowPrio gotools)
        golangci-lint
        gofumpt
        golines
        delve

        bash-language-server
        hadolint
        lua-language-server
        markdownlint-cli
        nixd
        nixfmt
        prettier
        pyright
        ruff
        shellcheck
        shfmt
        stylua
        tflint
        tofu-ls
        vscode-langservers-extracted
        yaml-language-server
      ];
    };
}
