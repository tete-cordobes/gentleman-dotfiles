#!/bin/bash
# Gentleman Dotfiles - Install Script

set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing Gentleman Dotfiles from $DOTFILES_DIR"

# Create config dirs
mkdir -p ~/.config/ghostty/shaders
mkdir -p ~/.config/zellij/layouts
mkdir -p ~/.config/aerospace
mkdir -p ~/.config/nvim/lua/plugins
mkdir -p ~/.claude/output-styles

# Ghostty
ln -sf "$DOTFILES_DIR/ghostty/config" ~/.config/ghostty/config
if [ -d "$DOTFILES_DIR/ghostty/shaders" ]; then
    for shader in "$DOTFILES_DIR/ghostty/shaders/"*.glsl; do
        [ -f "$shader" ] && ln -sf "$shader" ~/.config/ghostty/shaders/
    done
fi
echo "  ✓ Ghostty"

# Zellij
ln -sf "$DOTFILES_DIR/zellij/config.kdl" ~/.config/zellij/config.kdl
ln -sf "$DOTFILES_DIR/zellij/layouts/default.kdl" ~/.config/zellij/layouts/default.kdl
echo "  ✓ Zellij"

# Aerospace
ln -sf "$DOTFILES_DIR/aerospace/aerospace.toml" ~/.config/aerospace/aerospace.toml
echo "  ✓ Aerospace"

# Neovim plugins
cp "$DOTFILES_DIR/nvim/lua/plugins/smart-splits.lua" ~/.config/nvim/lua/plugins/smart-splits.lua
cp "$DOTFILES_DIR/nvim/lua/plugins/fzflua.lua" ~/.config/nvim/lua/plugins/fzflua.lua
echo "  ✓ Neovim plugins"

# Claude Code output style
cp "$DOTFILES_DIR/claude/output-styles/tete.md" ~/.claude/output-styles/tete.md
echo "  ✓ Claude Code style (Tete)"

echo ""
echo "==> Done! Remember to:"
echo "    1. Grant Aerospace accessibility permissions in System Settings"
echo "    2. Restart Ghostty for changes to take effect"
echo "    3. Set outputStyle to 'Tete' in ~/.claude/settings.json"
