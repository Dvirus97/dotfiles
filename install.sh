#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

DOTFILES_DIR="$HOME/dotfiles"

# --- Git User Configuration ---
GIT_USER_NAME="Dvirus97"
GIT_USER_EMAIL="klik5456@gmail.com"

echo "Starting new Mac setup..."

# 1. Install Homebrew if not installed
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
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
    git \
    gh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    atuin \
    starship \
    zoxide \
    fzf \
    eza \
    bat \
    uv

# 3. Configure Git globally
echo "Configuring Git..."
git config --global user.name "$GIT_USER_NAME"
git config --global user.email "$GIT_USER_EMAIL"
git config --global init.defaultBranch main

# 4. Install Nerd Font for icons
echo "Installing JetBrainsMono Nerd Font..."
brew install --cask font-jetbrains-mono-nerd-font

# 5. Install GUI apps and dev tools via Brew Cask
# echo "Installing Cursor, LM Studio, and Claude Code..."
# brew install --cask cursor lm-studio claude-code
echo "If you want to install Cursor, LM Studio, and Claude Code, run the following command:"
echo "brew install --cask cursor lm-studio claude-code"

# 6. Install Bun
if ! command -v bun &> /dev/null; then
    echo "Installing Bun..."
    curl -fsSL https://bun.sh/install | bash
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
else
    echo "Bun is already installed."
fi

# 7. Install Angular CLI globally via Bun
if command -v bun &> /dev/null; then
    echo "Installing Angular CLI..."
    bun install -g @angular/cli
fi

# 8. Link configuration files (Symlinks)
echo "Linking configuration files..."

link_file() {
    # src = original file (in dotfiles directory)
    local src="$1"
    # dest = destination location - where the link will be (in home directory)
    local dest="$2"

    # Skip if source file doesn't exist in dotfiles
    [ ! -f "$src" ] && return

    # Ensure destination parent directory exists
    mkdir -p "$(dirname "$dest")" # get the folder from the path. (ex: /a/b/c/file.txt -> /a/b/c)

    # Backup existing real file (if it's not already a symlink)
    if [ -f "$dest" ] && [ ! -L "$dest" ]; then
        mv "$dest" "${dest}.backup"
        echo "Backed up existing $dest to ${dest}.backup"
    fi

    ln -sf "$src" "$dest"
    echo "Linked $dest -> $src"
}

# Link .zshrc (creates a backup if a real file already exists)
# Link starship.toml
link_file "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/starship.toml" "$HOME/.config/starship.toml"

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
