{
  flake.modules.homeManager.zellij =
    { config, pkgs, ... }:
    let
      inherit (config.profile.appearance) catppuccin;
    in
    {
      home.packages = [ pkgs.zellij ];

      # Written as raw KDL so the keybinds stay readable. The catppuccin theme
      # is set here directly because the catppuccin module only wires zellij
      # through `programs.zellij`, which this module does not enable.
      xdg.configFile."zellij/config.kdl".text = ''
        default_shell "${pkgs.zsh}/bin/zsh"
        theme "catppuccin-${catppuccin.flavor}"
        mouse_mode true
        pane_frames false
        copy_on_select true
        show_startup_tips false
        show_release_notes false

        keybinds {
            shared_except "locked" {
                // Open the project picker in a floating pane
                bind "Ctrl f" {
                    Run "cd-to-project" {
                        floating true
                        close_on_exit true
                    }
                }

                // Vim-aware pane navigation. The plugin forwards ctrl+hjkl to
                // Neovim when it is focused, and moves zellij focus otherwise.
                bind "Ctrl h" {
                    MessagePlugin "https://github.com/hiasr/vim-zellij-navigator/releases/download/0.3.0/vim-zellij-navigator.wasm" {
                        name "move_focus";
                        payload "left";
                    }
                }
                bind "Ctrl j" {
                    MessagePlugin "https://github.com/hiasr/vim-zellij-navigator/releases/download/0.3.0/vim-zellij-navigator.wasm" {
                        name "move_focus";
                        payload "down";
                    }
                }
                bind "Ctrl k" {
                    MessagePlugin "https://github.com/hiasr/vim-zellij-navigator/releases/download/0.3.0/vim-zellij-navigator.wasm" {
                        name "move_focus";
                        payload "up";
                    }
                }
                bind "Ctrl l" {
                    MessagePlugin "https://github.com/hiasr/vim-zellij-navigator/releases/download/0.3.0/vim-zellij-navigator.wasm" {
                        name "move_focus";
                        payload "right";
                    }
                }
            }
        }
      '';
    };
}
