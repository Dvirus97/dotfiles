#!/bin/zsh

# Exit immediately if a command exits with a non-zero status
set -e

DOTFILES_DIR="$HOME/dotfiles"

# load (import) external files
[ -f "$DOTFILES_DIR/zsh/functions.zsh" ] && source "$DOTFILES_DIR/zsh/functions.zsh"


echo "Starting new Mac setup..."

# ==========================================
# Section 1: Homebrew Installation
# ==========================================
# Install Homebrew if not already installed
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
# Section 2: CLI Tools and Zsh Plugins
# ==========================================
echo "Installing CLI tools and Zsh plugins..."
brew bundle --file="$DOTFILES_DIR/Brewfile"

# ==========================================
# Section 3: Git Configuration
# ==========================================
echo "Configuring Git..."
# Load private git config if available (contains user name/email)
[ -f "$HOME/.private" ] && source "$HOME/.private"

# Prompt for Git user name if not set
if [ -z "$GIT_USER_NAME" ]; then
    read -p "Enter your Git user name: " GIT_USER_NAME
fi
# Prompt for Git user email if not set
if [ -z "$GIT_USER_EMAIL" ]; then
    read -p "Enter your Git email: " GIT_USER_EMAIL
fi

# Link Git configs before applying settings so writes land in the tracked files
link_item "$DOTFILES_DIR/gitconfig" "$HOME/.gitconfig"
link_item "$DOTFILES_DIR/gitattributes_global" "$HOME/.gitattributes_global"

# Apply Git global configuration
git config --global user.name "$GIT_USER_NAME"
git config --global user.email "$GIT_USER_EMAIL"
git config --global init.defaultBranch main

# ==========================================
# Section 4: GUI Apps and Dev Tools
# ==========================================
echo "GUI apps and dev tools are installed via Brewfile."
echo "To install Cursor, vscode-insiders, LM Studio, and Claude Code, run:"
echo "  brew install --cask cursor visual-studio-code visual-studio-code@insiders lm-studio claude-code"

# ==========================================
# Section 5: Bun Installation
# ==========================================
echo "Installing Bun..."
if ! command -v bun &> /dev/null; then
    curl -fsSL https://bun.sh/install | bash
    export BUN_INSTALL="$HOME/.bun"
    export PATH="$BUN_INSTALL/bin:$PATH"
else
    echo "Bun is already installed."
fi

# ==========================================
# Section 6: Angular CLI
# ==========================================
echo "Installing Angular CLI..."
if command -v bun &> /dev/null; then
    bun install -g @angular/cli
else
    echo "Skipping Angular CLI - Bun is not installed."
fi

# ==========================================
# Section 7: Link Configuration Files (Symlinks)
# ==========================================
echo "Linking configuration files..."

link_item "$DOTFILES_DIR/zshrc" "$HOME/.zshrc"
link_item "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"
link_item "$DOTFILES_DIR/config/ruff/ruff.toml" "$HOME/.config/ruff/ruff.toml"
link_item "$DOTFILES_DIR/config/yazi" "$HOME/.config/yazi"
link_item "$DOTFILES_DIR/config/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
link_item "$DOTFILES_DIR/raycast-scripts" "$HOME/raycast-scripts"
link_item "$DOTFILES_DIR/config/micro" "$HOME/.config/micro"
link_item "$DOTFILES_DIR/continue/config.yaml" "$HOME/.continue/config.yaml"
link_item "$DOTFILES_DIR/ai-rules" "$HOME/.continue/rules"
link_item "$DOTFILES_DIR/vscode-ide/chatLanguageModels.json" "$HOME/Library/Application Support/Code/User/chatLanguageModels.json"
link_item "$DOTFILES_DIR/vscode-ide/chatLanguageModels.json" "$HOME/Library/Application Support/Code - Insiders/User/chatLanguageModels.json"
link_item "$DOTFILES_DIR/ai-rules/claude.md" "$HOME/.claude/CLAUDE.md"

# ==========================================
# Section 8: Link Editor Configs (VS Code, Insiders, Cursor)
# ==========================================
echo "Linking VS Code / Insiders / Cursor configs..."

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
# Section 9: Apply macOS System Preferences
# ==========================================
echo "Applying macOS system preferences..."
if [ -f "$DOTFILES_DIR/macos.sh" ]; then
    chmod +x "$DOTFILES_DIR/macos.sh"
    "$DOTFILES_DIR/macos.sh"
fi

# ==========================================
# Enable Touch ID for sudo
# ==========================================
if [[ ! -f /etc/pam.d/sudo_local ]] || ! grep -q "^auth.*pam_tid.so" /etc/pam.d/sudo_local; then
    echo "Enabling Touch ID for sudo..."
    sed "s/^#auth/auth/" /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local > /dev/null
else
    echo "Touch ID for sudo is already enabled."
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
