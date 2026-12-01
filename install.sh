#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

DOTFILES_DIR="$HOME/dotfiles"

echo "Starting new Mac setup..."

# 1. Install Homebrew if not installed
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://githubusercontent.com)"
    
    # Add brew to PATH for the current session (supports Apple Silicon and Intel)
    if [ -f "/opt/homebrew/bin/brew" ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [ -f "/usr/local/bin/brew" ]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
else
    echo "Homebrew is already installed."
fi

# 2. Install CLI tools and Zsh plugins
echo "Installing CLI tools and Zsh plugins..."
brew install \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    atuin \
    starship \
    zoxide \
    fzf \
    eza \
    bat \
    uv

# 3. Install Nerd Font for icons
echo "Installing JetBrainsMono Nerd Font..."
brew install --cask font-jetbrains-mono-nerd-font

# 4. Install GUI apps and dev tools via Brew Cask
echo "Installing Cursor, LM Studio, and Claude Code..."
brew install --cask cursor lm-studio claude-code

# 5. Install Bun
if ! command -v bun &> /dev/null; then
    echo "Installing Bun..."
    curl -fsSL https://bun.sh | bash
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
else
    echo "Bun is already installed."
fi

# 6. Install Angular CLI globally via Bun
if command -v bun &> /dev/null; then
    echo "Installing Angular CLI..."
    bun install -g @angular/cli
fi

# 7. Link configuration files (Symlinks)
echo "Linking configuration files..."

# Create .config directory if it doesn't exist
mkdir -p "$HOME/.config"

# Link .zshrc (creates a backup if a real file already exists)
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
    mv "$HOME/.zshrc" "$HOME/.zshrc.backup"
    echo "Backed up existing .zshrc to .zshrc.backup"
fi
ln -sf "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
echo "Linked ~/.zshrc -> $DOTFILES_DIR/zshrc"

# Link starship.toml
if [ -f "$DOTFILES_DIR/starship.toml" ]; then
    if [ -f "$HOME/.config/starship.toml" ] && [ ! -L "$HOME/.config/starship.toml" ]; then
        mv "$HOME/.config/starship.toml" "$HOME/.config/starship.toml.backup"
        echo "Backed up existing starship.toml"
    fi
    ln -sf "$DOTFILES_DIR/starship.toml" "$HOME/.config/starship.toml"
    echo "Linked ~/.config/starship.toml -> $DOTFILES_DIR/starship.toml"
fi

echo ""
echo "Setup complete!"
echo "Manual steps remaining:"
echo "  1. Install Antigravity and Antigravity IDE manually."
echo "  2. Set your terminal font to 'JetBrainsMono Nerd Font'."
echo "  3. Restart your terminal or run: source ~/.zshrc"


# only create links 
# DOTFILES_DIR="$HOME/dotfiles"
# ln -sf "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
# mkdir -p ~/.config
# ln -sf "$DOTFILES_DIR/starship.toml" "$HOME/.config/starship.toml"
# source ~/.zshrc   


# commit change
# git add .
# git commit -m "msg"
# git push
