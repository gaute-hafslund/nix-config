{
  flake.modules.darwin.homebrew = {
    homebrew = {
      enable = true;
      taps = [
        "azure/azure"
      ];
      brews = [
        "azure/azure/azure-cli"
        "libpq" # psql and friends; keg-only, see profileExtra in programs/zsh.nix
      ];
      casks = [
        # Add your cask packages here
        # "app-name"
      ];
    };
  };
}
