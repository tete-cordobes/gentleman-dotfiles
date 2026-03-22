# Gentleman Dotfiles

Dev environment configs for macOS (Apple Silicon). Ghostty + Zellij + Aerospace + Neovim.

## Stack

| Tool | Purpose | Config |
|------|---------|--------|
| **Ghostty** | GPU-accelerated terminal (renderer only) | `ghostty/config` |
| **Zellij** | Terminal multiplexer (panes, tabs, sessions) | `zellij/config.kdl` |
| **Aerospace** | Tiling window manager (i3-like for macOS) | `aerospace/aerospace.toml` |
| **Neovim** | Editor (LazyVim) | `nvim/lua/plugins/` |
| **Zsh** | Shell (Oh-My-Zsh + Powerlevel10k) | `zsh/.zshrc` |

## Keybinding Philosophy

Three layers, zero conflicts:

```
Ctrl+Cmd  → Aerospace  (move WINDOWS across workspaces)
Alt       → Zellij     (move PANES inside Ghostty)
Neovim    → smart-splits.nvim (seamless Neovim ↔ Zellij navigation)
```

## Quick Reference

### Aerospace (window management)
| Keybind | Action |
|---------|--------|
| `Ctrl+Cmd+hjkl` | Focus window |
| `Ctrl+Cmd+Shift+hjkl` | Move window |
| `Ctrl+Cmd+1-5` | Switch workspace |
| `Ctrl+Cmd+Shift+1-5` | Move window to workspace |
| `Ctrl+Cmd+f` | Fullscreen |
| `Ctrl+Cmd+;` | Service mode (r=reset, f=float toggle) |

### Zellij (terminal multiplexing)
| Keybind | Action |
|---------|--------|
| `Alt+v` / `Alt+d` | Split right / down |
| `Alt+hjkl` | Navigate panes |
| `Alt+w` | Close pane |
| `Alt+t` | New tab |
| `Alt+1-5` | Go to tab |
| `Alt+f` | Floating pane |
| `Alt+z` | Fullscreen pane |
| `Ctrl+g` | Locked mode (pass-through) |
| `Ctrl+s → d` | Detach session |
| `Ctrl+s → w` | Session manager |

### Neovim
| Keybind | Action |
|---------|--------|
| `Alt+hjkl` | Navigate splits/panes (seamless with Zellij) |
| `<leader>gw` | Git worktrees (fzf-lua) |
| `<leader>ga` | Add git worktree |

## Theme: Gentleman Dots

Dark theme with consistent colors across all tools.

```
Background:  #06080f
Foreground:  #f3f6f9
Cursor:      #e0c15a (gold)
Selection:   #263356
Red:         #cb7c94
Green:       #b7cc85
Yellow:      #ffe066
Blue:        #7fb4ca
Magenta:     #ff8dd7
Cyan:        #7aa89f
```

## Install

```bash
# Dependencies
brew install ghostty zellij
brew install --cask nikitabobko/tap/aerospace
brew install neovim fzf fd ripgrep bat zoxide atuin

# Symlink configs
ln -sf $(pwd)/ghostty/config ~/.config/ghostty/config
ln -sf $(pwd)/ghostty/shaders ~/.config/ghostty/shaders
ln -sf $(pwd)/zellij/config.kdl ~/.config/zellij/config.kdl
ln -sf $(pwd)/zellij/layouts ~/.config/zellij/layouts
ln -sf $(pwd)/aerospace/aerospace.toml ~/.config/aerospace/aerospace.toml
cp nvim/lua/plugins/smart-splits.lua ~/.config/nvim/lua/plugins/
cp nvim/lua/plugins/fzflua.lua ~/.config/nvim/lua/plugins/

# macOS permissions
# Aerospace needs: System Settings → Privacy & Security → Accessibility
```

## Claude Code Output Style

The `claude/output-styles/tete.md` file is a custom Claude Code output style — andaluz cordobes. Copy to `~/.claude/output-styles/` and set `"outputStyle": "Tete"` in `~/.claude/settings.json`.
