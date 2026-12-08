# Export clean dotfiles summary to Desktop (excluding noisy/binary files)
dotexport() {
    local output="$HOME/Desktop/dotfiles-all.txt"
    local excludes=(
        -not -path "*/.*"
        -not -name "*.rayconfig"
        -not -name "docs.html"
        -not -name "cspell-words.txt"
        -not -path "./raycast/extensions.txt"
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

# Sync dotfiles to GitHub from anywhere
dotpush() {
    local msg="${1:-Update dotfiles}"
    (
        cd "$HOME/dotfiles" && \
        git add . && \
        git commit -m "$msg" && \
        git push
    )
}

# Safely move a config file/folder to ~/dotfiles and replace it with a symlink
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
    echo "📋 Copy this line into your ~/dotfiles/install.sh:"
    echo "link_item \"$install_src\" \"$install_dest\""
}


# Start local HTTP server and copy network URL to clipboard
pyshare() {
    local port=${1:-8000}
    local url="http://$(ipconfig getifaddr en0):$port"
    echo "$url" | pbcopy
    echo "Copied & Running: $url"
    python3 -m http.server "$port"
}

# Yazi file manager wrapper (changes directory on exit)
y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# Helper function to create symlinks
# Creates a symlink from src (real file) to dest (only link will be there)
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
