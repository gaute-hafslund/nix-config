{
  flake.modules.homeManager.zed =
    { config, pkgs, ... }:
    let
      catppuccinFlavor =
        {
          latte = "Latte";
          frappe = "Frappé";
          macchiato = "Macchiato";
          mocha = "Mocha";
        }
        .${config.profile.appearance.catppuccin.flavor};
    in
    {
      home.packages = with pkgs; [
        # Go toolchain — matches happi.operator `make lint` (golangci-lint v2 with gci/gofumpt/golines)
        gopls
        gotools
        golangci-lint
        gofumpt
        gci
        golines
        delve

        # Other LSPs / formatters mirroring the old neovim setup
        bash-language-server
        hadolint
        lua-language-server
        markdownlint-cli
        nixd
        nixfmt-rfc-style
        nodePackages.prettier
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

      programs.zed-editor = {
        enable = true;
        installRemoteServer = true;

        extensions = [
          "catppuccin"
          "catppuccin-icons"
          "nix"
          "toml"
          "dockerfile"
          "docker-compose"
          "kubernetes"
          "helm"
          "terraform"
          "make"
          "git-firefly"
        ];

        userSettings = {
          theme = "Catppuccin ${catppuccinFlavor}";
          icon_theme = "Catppuccin ${catppuccinFlavor}";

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

          autosave = "off";
          restore_on_startup = "last_session";

          # Diagnostics: surface gopls + golangci-lint warnings/errors inline
          diagnostics = {
            include_warnings = true;
            inline = {
              enabled = true;
              update_debounce_ms = 250;
            };
          };

          # Project-wide linter integration via gopls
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
              # Format chain mirrors `gci` + `gofumpt` + `golines` from the
              # happi.operator .golangci.toml so saves match `make lint`.
              formatter = [
                {
                  external = {
                    command = "gci";
                    arguments = [
                      "write"
                      "--skip-generated"
                      "-s"
                      "standard"
                      "-s"
                      "default"
                      "-s"
                      "prefix(github.com/HafslundEcoVannkraft,github.com/hafslundkraft)"
                      "-s"
                      "blank"
                      "-s"
                      "dot"
                      "-s"
                      "localmodule"
                      "-"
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

        userKeymaps = [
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

        userTasks = [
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
      };
    };
}
