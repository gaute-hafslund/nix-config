# nix-darwin config

A single Nix flake managing my macOS workstation. Forked from
[AlexNabokikh/nix-config](https://github.com/AlexNabokikh/nix-config) and
trimmed down to Mac-only.

The repo follows the [dendritic pattern](https://github.com/mightyiam/dendritic):
every file under `modules/` is auto-imported by [`import-tree`](https://github.com/vic/import-tree).

## Showcase

![macos](./assets/screenshots/mac.png)

## Layout

```text
.
├── flake.nix         # Inputs; imports everything in modules/
├── Makefile          # Common rebuild, update, and check commands
└── modules/
    ├── base.nix      # Composes features into darwin.base and homeManager.base
    ├── profile/      # Identity and shared appearance settings (fonts, catppuccin)
    ├── hosts/        # Host definitions (one per Mac)
    ├── darwin/       # macOS system features (keyboard, sudo, system-preferences)
    ├── desktop/wm/   # Window manager (aerospace)
    ├── programs/     # Home-Manager program modules (ghostty, zed, git, zellij, zsh, …)
    └── *.nix         # Cross-class features (fonts, users, catppuccin, …)
```

## Conventions

- Files under `modules/darwin/` and `modules/programs/` declare modules of a single class (`darwin.*`, `homeManager.*`).
- Files at the root of `modules/` declare composites for more than one class. For example, `fonts.nix` declares `darwin.fonts`.
- `modules/base.nix` collects every feature into `darwin.base` and `homeManager.base`. New features are registered there.
- Hosts in `modules/hosts/` import `darwin.base` plus any opt-in extras such as `darwin.aerospace`.

## What's installed

| Area | Tooling |
|---|---|
| Terminal | **Ghostty** (catppuccin) with zellij + zsh |
| Editor | **Zed** with `vim_mode`, gopls + golangci-lint integration (gci → gofumpt → golines), nixd, ruff, pyright, tofu-ls, yamlls |
| Shell | Zsh + Starship (k8s context + Azure subscription) + Atuin + FZF + extensive kubectl aliases |
| Git | git + delta + lazygit |
| K8s | kubectl, kubectx, k9s, kubelogin |
| Cloud | azure-cli, opentofu |
| Containers | podman + podman-tui + podman-compose + colima |
| AI | claude-code, opencode, MCP (Nix MCP server) |
| WM | Aerospace tiling |
| Misc CLI | bat, btop, eza, fd, ripgrep, jq, dig, fastfetch, nh |
| Mac apps | Raycast, Hidden Bar, Mos |

## How to use this repo for yourself

### 1. Fork and clone

Fork this repository and clone the fork.

### 2. Replace personal settings

[`modules/profile/preferences.nix`](modules/profile/preferences.nix) declares the personal settings shared across all hosts: name, email, GPG key, Catppuccin flavor, and fonts. Replace `modules/profile/avatar` with your own image.

### 3. Replace the host

[`modules/hosts/work-mac.nix`](modules/hosts/work-mac.nix) targets a specific Mac. Update the hostname (use `scutil --get LocalHostName`) and `primaryUser`:

```nix
{ config, ... }:
let
  inherit (config.flake.modules) darwin;
in
{
  configurations.darwin."<your-hostname>".module = {
    imports = [
      darwin.base
      darwin.aerospace
    ];

    primaryUser = "<your-username>";
    system.stateVersion = 6;
  };
}
```

New host files are picked up by `import-tree` automatically (don't forget `git add` new files).

### 4. Build

```sh
make bootstrap-mac     # one-shot: install Nix and nix-darwin on a fresh Mac
make darwin-rebuild    # apply system config
make flake-check       # validate the flake
make flake-update      # bump inputs
```

`make help` lists all targets. The `Makefile` defaults to `.#$(hostname)`, so the flake output named after the machine's hostname is selected automatically.

### 5. Install apps that aren't in nixpkgs

`Ghostty.app` (nixpkgs builds it Linux-only) and `Zed.app` (if you prefer the official binary) are best installed via Homebrew or the official `.dmg`:

```sh
brew install --cask ghostty zed
```

The home-manager modules manage their config files; the app binaries are external.

## Adding modules

- A new Home-Manager program lives in `modules/programs/<name>.nix` and declares `flake.modules.homeManager.<name>`. Register `homeManager.<name>` in `homeManager.base.imports` inside `modules/base.nix`.
- A new Darwin-only system feature lives in `modules/darwin/<name>.nix`, declares `flake.modules.darwin.<name>`, and is registered in `darwin.base.imports`.
- A feature spanning more than one class lives at the root of `modules/` and declares one composite per class.

## License

MIT — see [LICENSE](LICENSE).
