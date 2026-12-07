#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

DOTFILES_DIR="$HOME/dotfiles"

echo "Starting new Mac setup..."

# ==========================================
# 1. Install Homebrew if not installed
# ==========================================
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

# ==========================================
# 2. Install CLI tools and Zsh plugins
# ==========================================
echo "Installing CLI tools and Zsh plugins..."
brew bundle --file="$DOTFILES_DIR/Brewfile"

# ==========================================
# 3. Configure Git globally
# ==========================================
# --- Git User Configuration ---
echo "Configuring Git..."
[ -f "$HOME/.private" ] && source "$HOME/.private"

if [ -z "$GIT_USER_NAME" ]; then
    read -p "Enter your Git user name: " GIT_USER_NAME
fi
if [ -z "$GIT_USER_EMAIL" ]; then
    read -p "Enter your Git email: " GIT_USER_EMAIL
fi

git config --global user.name "$GIT_USER_NAME"
git config --global user.email "$GIT_USER_EMAIL"
git config --global init.defaultBranch main

# ==========================================
# 4. Install GUI apps and dev tools via Brew Cask
# ==========================================
echo "If you want to install Cursor, vscode-insiders, LM Studio, and Claude Code, run the following command:"
echo "brew install --cask cursor visual-studio-code visual-studio-code@insiders lm-studio claude-code"

# ==========================================
# 5. Install Bun
# ==========================================
if ! command -v bun &> /dev/null; then
    echo "Installing Bun..."
    curl -fsSL https://bun.sh/install | bash
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
else
    echo "Bun is already installed."
fi

# ==========================================
# 6. Install Angular CLI globally via Bun
# ==========================================
if command -v bun &> /dev/null; then
    echo "Installing Angular CLI..."
    bun install -g @angular/cli
fi

# ==========================================
# 7. Link configuration files (Symlinks)
# ==========================================
echo "Linking configuration files..."

link_item() {
    # src = original file (in dotfiles directory)
    local src="$1"
    # dest = destination location - where the link will be (in home directory)
    local dest="$2"


    # Skip if source doesn't exist in dotfiles
    [ ! -e "$src" ] && return

    # Ensure destination parent directory exists
    mkdir -p "$(dirname "$dest")" # get the folder from the path. (ex: /a/b/c/file.txt -> /a/b/c)

    # Backup existing real file or directory (if it's not already a symlink)
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        mv "$dest" "${dest}.backup"
        echo "Backed up existing $dest to ${dest}.backup"
    fi

    # Remove existing symlink before creating a new one (important for directories)
    [ -L "$dest" ] && rm "$dest"

    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
}

link_item "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
link_item "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"
link_item "$DOTFILES_DIR/config/ruff/ruff.toml" "$HOME/.config/ruff/ruff.toml"
link_item "$DOTFILES_DIR/config/yazi" "$HOME/.config/yazi"
link_item "$DOTFILES_DIR/config/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
link_item "$DOTFILES_DIR/raycast-scripts" "$HOME/raycast-scripts"
link_item "$DOTFILES_DIR/config/micro" "$HOME/.config/micro"

# ==========================================
# 8. Link VS Code, Insiders & Cursor Configs
# ==========================================
EDITOR_CONFIGS=(
    "$HOME/Library/Application Support/Code/User"
    "$HOME/Library/Application Support/Code - Insiders/User"
    "$HOME/Library/Application Support/Cursor/User"
)
for target_dir in "${EDITOR_CONFIGS[@]}"; do
    link_item "$DOTFILES_DIR/vscode-ide/settings.json" "$target_dir/settings.json"
    link_item "$DOTFILES_DIR/vscode-ide/keybindings.json" "$target_dir/keybindings.json"
    link_item "$DOTFILES_DIR/vscode-ide/snippets" "$target_dir/snippets"
done

# ==========================================
# 9. Apply macOS System Preferences
# ==========================================
if [ -f "$DOTFILES_DIR/macos.sh" ]; then
    chmod +x "$DOTFILES_DIR/macos.sh"
    "$DOTFILES_DIR/macos.sh"
fi

echo ""
echo "Setup complete!"
echo "Manual steps remaining:"
echo "  1. Install Antigravity and Antigravity IDE manually."
echo "  2. Set your terminal font to 'JetBrainsMono Nerd Font'."
echo "  3. Restart your terminal or run: source ~/.zshrc"
echo ""
echo "Optional - Install Editor Extensions (run after installing the editors):"
echo "  # VS Code:"
echo "  grep -E -v '^\s*(#|$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 vscode --install-extension"
echo ""
echo "  # VS Code Insiders:"
echo "  grep -E -v '^\s*(#|$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 code --install-extension"
echo ""
echo "  # Cursor:"
echo "  grep -E -v '^\s*(#|$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-cursor.txt | xargs -L 1 cursor --install-extension"


###########################
# Explain
###########################
# -f : check if the file exists
# -e : check if the route(path) exists (folder, file, link)
# -L : check if the file is a symbolic link
# -d : check if the file is a directory
# -z : check if the string is empty (zero length)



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
