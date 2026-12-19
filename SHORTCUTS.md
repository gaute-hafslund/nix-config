# Keyboard Shortcuts Cheat Sheet

A consolidated reference for all keybindings defined by this nix-config, plus the
Vimium defaults used in Chrome.

## Table of contents
- [AeroSpace (window manager)](#aerospace-window-manager)
- [macOS hotkeys](#macos-hotkeys)
- [Zellij](#zellij)
- [Ghostty](#ghostty)
- [Zsh](#zsh)
- [fzf](#fzf)
- [Zed](#zed-vim-normal-mode)
- [k9s](#k9s)
- [Vimium (Chrome)](#vimium--chrome-extension-defaults)

---

## AeroSpace (window manager)

Source: `modules/desktop/wm/aerospace.nix`

### Launch apps
| Keys | Action |
|---|---|
| `alt+shift+enter` | Open Ghostty |
| `alt+shift+b` | Open Google Chrome |
| `alt+shift+t` | Open Microsoft Teams |
| `alt+shift+f` | Open Finder |

### Window control
| Keys | Action |
|---|---|
| `alt+q` | Close window |
| `alt+m` | Toggle fullscreen |
| `alt+f` | Toggle floating/tiling |
| `alt+h` / `alt+j` / `alt+k` / `alt+l` | Focus left / down / up / right |
| `alt+ctrl+h` / `j` / `k` / `l` | Move window left / down / up / right |
| `alt+shift+-` | Shrink (resize -50) |
| `alt+shift+=` | Grow (resize +50) |

### Workspaces
| Keys | Action |
|---|---|
| `alt+1` … `alt+9` | Switch to workspace 1–9 |
| `alt+shift+1` … `alt+shift+9` | Move window to workspace 1–9 (follow focus) |
| `alt+tab` | Toggle previous workspace |
| `alt+shift+tab` | Move workspace to next monitor |

### Modes
| Keys | Action |
|---|---|
| `alt+p` | Enter passthrough mode (`alt+p` / `esc` to exit) |
| `alt+shift+;` | Enter service mode |

### Service-mode bindings (after `alt+shift+;`)
| Keys | Action |
|---|---|
| `esc` | Reload config + back to main |
| `r` | Flatten workspace tree + back to main |
| `f` | Toggle float/tile + back to main |
| `backspace` | Close all windows but current + back to main |
| `alt+shift+h` / `j` / `k` / `l` | Join container left / down / up / right + back to main |

---

## macOS hotkeys

Source: `modules/darwin/keyboard.nix`

| Keys | Action |
|---|---|
| `option+N` | Show Notification Center |
| `shift+option+R` | Screenshot and recording options |
| `option+space` | Next input source |
| `ctrl+cmd+C` | Paste without formatting |
| `cmd+ctrl+L` | Lock Screen (menu key) |
| `ctrl+shift+V` | Paste and Match Style (menu key) |
| *disabled* | Spotlight (`cmd+space`), previous input source, Help menu |

---

## Zellij

Source: `modules/programs/zellij.nix` — zellij's default modal keys, no prefix.

### Always available
| Keys | Action |
|---|---|
| `ctrl+f` | Open `cd-to-project` in a floating pane (opens the chosen project as a new tab) |

### Modes (enter with the key, then act; `esc` returns to normal)
| Keys | Mode |
|---|---|
| `ctrl+p` | Pane — `n` new pane, `r` / `d` split right / down, `x` close, `h`/`j`/`k`/`l` move, `f` fullscreen |
| `ctrl+t` | Tab — `n` new tab, `x` close, `h` / `l` prev / next, `r` rename, `1`–`9` jump |
| `ctrl+n` | Resize — `h`/`j`/`k`/`l` grow/shrink |
| `ctrl+h` | Move pane |
| `ctrl+s` | Scroll / search |
| `ctrl+o` | Session — detach with `d` |
| `ctrl+g` | Locked — passes every key through to the program (use inside vim) |

---

## Ghostty

Source: `modules/programs/ghostty.nix`

| Keys | Action |
|---|---|
| `ctrl+/` | Send `\x1f` (Unit Separator) |

---

## Zsh

Source: `modules/programs/zsh.nix`

| Keys | Action |
|---|---|
| `ctrl+backspace` (`^H`) | Delete word backward |
| `ctrl+→` / `ctrl+←` | Forward / backward word |
| `ctrl+v` | Edit command in `$EDITOR` |
| `option+c` (`ć` on mac) | fzf cd-widget |

---

## fzf

Source: `modules/programs/fzf.nix`

| Keys | Action |
|---|---|
| `?` | Toggle preview |
| `ctrl+a` | Select all |
| `ctrl+e` | Open selection in nvim |
| `ctrl+y` | Copy selection to clipboard |

---

## Zed (vim normal mode)

Source: `modules/programs/zed.nix`

| Keys | Action |
|---|---|
| `space f f` | File finder |
| `space f g` | Project search (grep) |
| `space e` | Project panel |
| `space g` | Git panel |
| `space x x` | Diagnostics list |
| `[ d` / `] d` | Previous / next diagnostic |
| `g d` | Go to definition |
| `g r` | Find all references |
| `K` | Hover |

---

## k9s

Source: `modules/programs/k8s.nix`

| Keys | Action |
|---|---|
| `shift+1` | Pods |
| `shift+2` | Deployments |
| `shift+3` | Nodes |
| `shift+4` | Services |
| `shift+5` | Ingress |
| `shift+6` | Pulses |
| `shift+7` | Events |

---

## Vimium — Chrome extension defaults

Not managed by this config — listed here for reference. If you switch to Vimium C
or SurfingKeys, this section will need updating.

### Navigating the page
| Keys | Action |
|---|---|
| `j` / `k` | Scroll down / up |
| `h` / `l` | Scroll left / right |
| `d` / `u` | Scroll half page down / up |
| `gg` / `G` | Top / bottom of page |
| `zH` / `zL` | Scroll all the way left / right |
| `r` | Reload page |
| `yy` | Copy current URL |
| `p` / `P` | Open clipboard URL in current / new tab |
| `i` | Insert mode (disable Vimium until `Esc`) |
| `v` | Visual mode (caret) |

### Following links (hint mode)
| Keys | Action |
|---|---|
| `f` | Show link hints, open in current tab |
| `F` | Show link hints, open in new tab |
| `<a-f>` | Open multiple links in new tabs |
| `yf` | Copy a link URL to clipboard |

### Tabs
| Keys | Action |
|---|---|
| `J` / `gT` | Previous tab |
| `K` / `gt` | Next tab |
| `g0` / `g$` | First / last tab |
| `t` | New tab |
| `x` | Close current tab |
| `X` | Reopen closed tab |
| `<<` / `>>` | Move tab left / right |
| `T` | Search through open tabs |
| `W` | Move tab to new window |
| `yt` | Duplicate current tab |
| `^` | Switch to last-used tab |

### History / navigation
| Keys | Action |
|---|---|
| `H` | Back |
| `L` | Forward |
| `gu` | Go up URL path |
| `gU` | Go to root of URL |

### Find
| Keys | Action |
|---|---|
| `/` | Enter find mode |
| `n` / `N` | Next / previous match |

### Vomnibar (omnibar-style launcher)
| Keys | Action |
|---|---|
| `o` | Open URL / bookmark / history (current tab) |
| `O` | Same, in new tab |
| `b` | Open bookmark (current tab) |
| `B` | Open bookmark (new tab) |
| `T` | Search open tabs |
| `ge` / `gE` | Edit current URL (current / new tab) |

### Marks
| Keys | Action |
|---|---|
| `m{a-z}` | Set local mark |
| `m{A-Z}` | Set global mark |
| `'{a-z}` | Jump to local mark |
| `'{A-Z}` | Jump to global mark |

### Misc
| Keys | Action |
|---|---|
| `?` | Show help |
| `gi` | Focus first/next text input |
| `gf` | Cycle through frames |
| `gF` | Focus main/top frame |
| `<Esc>` | Exit current mode |
