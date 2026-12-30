# dotfiles.zsh — functions for managing the ~/dotfiles repository itself

# @doc Export clean text dotfiles to a summary file on the Desktop
dotexport() {
    local output="$HOME/Desktop/dotfiles-all.txt"
    local excludes=(
        -not -path "*/.*"
        -not -name "*.rayconfig"
        -not -name "docs.html"
        -not -name "cspell-words.txt"
        -not -name "links.conf"
        -not -path "./config/micro/buffers/*"
        -not -path "./config/micro/backups/*"
        -not -path "./raycast/*.rayconfig"
        -not -path "./vscode-ide/extensions/extensions-insiders.txt"
    )

    (
        cd "$HOME/dotfiles" && \
        find . -maxdepth 4 "${excludes[@]}" -type f | sort | while read -r f; do
            echo "=== FILE: $f ==="
            cat "$f"
            echo ""
        done
    ) > "$output" && echo "✅ Clean export saved to $output"
}

# @doc Commit and push dotfiles to GitHub from any directory
dotpush() {
    local msg="${1:-Update dotfiles}"
    (
        cd "$HOME/dotfiles" && \
        git add . && \
        git commit -m "$msg" && \
        git push
    )
}

# @doc Toggle the cmd+l / cmd+i / cmd+shift+i block between Claude Code and Copilot
kb_ai() {
    local file="$HOME/dotfiles/vscode-ide/keybindings.json"
    local script="$HOME/dotfiles/scripts/keybindings/toggle.py"

    if [[ ! -f "$file" ]]; then
        echo "Error: '$file' not found."
        return 1
    fi
    if [[ ! -f "$script" ]]; then
        echo "Error: '$script' not found."
        return 1
    fi

    python3 "$script" "$file"
}

# @doc Move a home config into dotfiles and replace it with a symlink
dotadd() {
    local target="$1"

    # 1. Check that an argument was provided
    if [ -z "$target" ]; then
        echo "Usage: dotadd <path-to-file-or-folder>"
        return 1 # exit with error
    fi

    # Resolve full path
    local full_target="${target:a}" # A = absolute path (zsh specific) - convert (relative or absolute path) to absolute path
                                    # a = Resolve full path (without resolving symlinks yet)

    # 2. Safety checks
    if [ ! -e "$full_target" ]; then
        echo "Error: '$full_target' does not exist."
        return 1
    fi

    # Check if the target is a symlink
    if [ -L "${full_target%/}" ]; then # %/ = remove trailing slash if it exists
        echo "Error: '$full_target' is already a symlink!"
        return 1
    fi

    if [[ "$full_target" != "$HOME/"* ]]; then
        echo "Error: Target must be inside your home directory ($HOME)."
        return 1
    fi

    if [[ "$full_target" == "$HOME/dotfiles" || "$full_target" == "$HOME/dotfiles/"* ]]; then
        echo "Error: Target is already inside ~/dotfiles!"
        return 1
    fi

    # 3. Calculate relative path inside ~/dotfiles (removes leading dot for cleanliness)
    local rel_path="${full_target#$HOME/}" # remove $HOME/ from the beginning of the path
    # /Users/dvirus/.config/ruff.toml -> .config/ruff.toml
    rel_path="${rel_path#.}" # remove leading dot if it exists
    # .config/ruff.toml -> config/ruff.toml
    local dest="$HOME/dotfiles/$rel_path"

    # Check if the destination already exists in dotfiles
    if [ -e "$dest" ]; then
        echo "Error: '$dest' already exists in dotfiles. Aborting to prevent overwrite."
        return 1
    fi

    # 4. Move original to dotfiles and create symlink back
    mkdir -p "$(dirname "$dest")"
    mv "$full_target" "$dest"
    link_item "$dest" "$full_target"

    # 5. Format clean paths with variables for install.sh
    local install_src="\$DOTFILES_DIR/$rel_path"
    local install_dest="\$HOME/${full_target#$HOME/}"


    echo "✅ Success!"
    echo "   Moved:  $full_target -> $dest"
    echo ""
    echo "📋 Add this line to ~/dotfiles/links.conf:"
    echo "$rel_path|${full_target#$HOME/}"
}

# @doc Create or replace a symlink between a dotfiles source and home destination
link_item() {
    local src="$1"
    local dest="$2"

    # Skip if source doesn't exist in dotfiles
    [ ! -e "$src" ] && return

    # Ensure destination parent directory exists
    mkdir -p "$(dirname "$dest")" # get the folder from the path. (ex: /a/b/c/file.txt -> /a/b/c)

    # Backup existing real file or directory (if not already a symlink)
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        mv "$dest" "${dest}.backup"
        echo "Backed up existing $dest to ${dest}.backup"
    fi

    # Remove existing symlink before creating a new one
    [ -L "$dest" ] && rm "$dest"

    ln -s "$src" "$dest"
    echo "Linked $dest -> $src"
}