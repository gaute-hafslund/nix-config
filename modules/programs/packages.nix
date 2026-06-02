{
  flake.modules.homeManager.packages =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        azure-cli
        colima
        dig
        eza
        fd
        hidden-bar
        jq
        kubelogin
        mos
        nh
        nodejs
        openconnect
        opentofu
        pipenv
        podman
        podman-compose
        podman-tui
        python3
        raycast
        ripgrep
      ];
    };
}
