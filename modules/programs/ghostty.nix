{
  flake.modules.homeManager.ghostty =
    { config, pkgs, ... }:
    {
      # Manage Ghostty config + integrations only. The Ghostty.app itself is
      # installed via the official .dmg / Homebrew cask — `pkgs.ghostty` is
      # marked Linux-only in nixpkgs, so `installVimSyntax`/`installBatSyntax`
      # have to stay off (they need a real package to copy files from).
      programs.ghostty = {
        enable = true;
        package = null;
        installVimSyntax = false;
        installBatSyntax = false;
        enableZshIntegration = true;

        settings = {
          font-family = config.profile.appearance.fonts.terminal.family;
          font-size = config.profile.appearance.fonts.terminal.size.darwin;
          theme = "catppuccin-${config.profile.appearance.catppuccin.flavor}";

          command = "${pkgs.zsh}/bin/zsh -l -c 'zellij attach --create main'";

          window-decoration = false;
          window-padding-x = 6;
          window-padding-y = 2;
          window-save-state = "always";

          copy-on-select = "clipboard";
          mouse-hide-while-typing = true;
          confirm-close-surface = false;

          keybind = [
            "ctrl+slash=text:\\x1f"
          ];
        };
      };
    };
}
