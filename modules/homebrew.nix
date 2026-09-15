{
  flake.modules.darwin.homebrew = {
    homebrew = {
      enable = true;
      brews = [
        "azure-cli"
      ];
      casks = [
        # Add your cask packages here
        # "app-name"
      ];
    };
  };
}
