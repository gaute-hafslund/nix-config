{ config, ... }:
let
  inherit (config.flake.modules)
    generic
    darwin
    homeManager
    ;
  commonImports = [
    generic.profile
    generic.primaryUser
    generic.primaryUserHome
    generic.nixSettings
  ];
in
{
  flake.modules.darwin.base = {
    imports = commonImports ++ [
      darwin.fonts
      darwin.keyboard
      darwin.sudo
      darwin.systemPreferences
      darwin.users
      darwin.zsh
    ];
    home-manager.sharedModules = [ homeManager.base ];
  };

  flake.modules.homeManager.base = {
    imports = [
      generic.profile
      homeManager.atuin
      homeManager.bat
      homeManager.btop
      homeManager.catppuccin
      homeManager.claudeCode
      homeManager.fastfetch
      homeManager.fzf
      homeManager.ghostty
      homeManager.git
      homeManager.go
      homeManager.gpg
      homeManager.k8s
      homeManager.mcp
      homeManager.opencode
      homeManager.packages
      homeManager.scripts
      homeManager.starship
      homeManager.zed
      homeManager.zellij
      homeManager.zsh
    ];
  };
}
