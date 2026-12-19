{
  flake.modules.homeManager.packages =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        azure-cli
        colima
        dig
        docker
        eza
        fd
        hidden-bar
        jq
        kubelogin
        mos
        nh
        nmap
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
