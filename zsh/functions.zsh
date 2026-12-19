[ -f "${0:A:h}/helpers.zsh" ] && source "${0:A:h}/helpers.zsh" # {0:A:h} current folder

# @doc Export clean text dotfiles to a summary file on the Desktop
dotexport() {
    local output="$HOME/Desktop/dotfiles-all.txt"
    local excludes=(
        -not -path "*/.*"
        -not -name "*.rayconfig"
        -not -name "docs.html"
        -not -name "cspell-words.txt"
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
    echo "📋 Copy this line into your ~/dotfiles/install.sh:"
    echo "link_item \"$install_src\" \"$install_dest\""
}


# @doc Start a local HTTP server and copy its network URL
pyshare() {
    local port=${1:-8000}
    local url="http://$(ipconfig getifaddr en0):$port"
    echo "$url" | pbcopy
    echo "Copied & Running: $url"
    python3 -m http.server "$port"
}

# @doc Open Yazi and change to the directory selected when it exits
y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# @doc Compare two files of items line by line, ignoring comments and blank lines
difflist() {
    local a="$1" b="$2"
    if [ -z "$a" ] || [ -z "$b" ]; then
        echo "Usage: difflist <file-a> <file-b>"
        return 1
    fi
    for f in "$a" "$b"; do
        [ -f "$f" ] || { echo "Error: '$f' not found."; return 1; }
    done

    # Drop comments and blank lines, normalize whitespace, sort -u.
    local tmp_a tmp_b
    tmp_a=$(mktemp) tmp_b=$(mktemp)
    grep -vE '^[[:space:]]*(#|$)' "$a" | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//' | sort -u > "$tmp_a"
    grep -vE '^[[:space:]]*(#|$)' "$b" | sed -E 's/[[:space:]]+/ /g; s/^ //; s/ $//' | sort -u > "$tmp_b"

    _header "Only in $(basename "$a")" "red"
    comm -23 "$tmp_a" "$tmp_b"

    _header "Only in $(basename "$b")" "red"
    comm -13 "$tmp_a" "$tmp_b"

    _header "In both ($(comm -12 "$tmp_a" "$tmp_b" | wc -l | tr -d ' '))" "red"

    rm -f "$tmp_a" "$tmp_b"
}

# @doc Dump Insiders exts and diff vs main lists.
vscextdump() {
    local ext_dir="$HOME/dotfiles/vscode-ide/extensions"
    local out="$ext_dir/extensions-insiders.txt"

    _header "Exporting VS Code Insiders extensions" "cyan"
    code-insiders --list-extensions | sort > "$out"
    echo "Saved to $out"

    # Compare against the common + per-editor lists combined
    _header "Comparing against extensions-common.txt" "cyan"
    difflist "$ext_dir/extensions-common.txt" "$out"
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

# Configuration tag for self-documenting dotfiles (JSDoc style)
_DOTHELP_TAG="@doc"

# @doc Search documented commands and load the selected one into the active prompt
dothelp() {
  local zsh_dir="${DOTFILES_DIR:-$HOME/dotfiles}/zsh"

  local selected=$(python3 -c '
import glob, os, re, sys

tag = sys.argv[1]
zsh_dir = sys.argv[2]

# Matches "# @doc Description" OR "# @doc [custom_cmd] Description"
pattern = re.compile(r"^\s*#\s*" + re.escape(tag) + r"\s+(?:\[([^\]]+)\]\s+)?(.+)$")
cmd_pattern = re.compile(r"^\s*(?:alias\s+|function\s+)?([a-zA-Z0-9_-]+)\s*(?:=|\(\))")

items = []
for path in sorted(glob.glob(os.path.join(zsh_dir, "*.zsh"))):
    filename = os.path.basename(path)
    with open(path, encoding="utf-8") as f:
        lines = f.readlines()
    for i, line in enumerate(lines):
        m = pattern.match(line)
        if m and (m.group(1) or i + 1 < len(lines)):
            custom_cmd, desc = m.group(1), m.group(2).strip()
            if custom_cmd:
                cmd = custom_cmd.strip()
            else:
                cmd_match = cmd_pattern.match(lines[i + 1])
                cmd = cmd_match.group(1) if cmd_match else "unknown"
            items.append((cmd, desc, filename))

if not items:
    sys.exit(0)

max_cmd = max(len(x[0]) for x in items)
max_desc = max(len(x[1]) for x in items)

for cmd, desc, filename in items:
    print(f"{cmd:<{max_cmd}}  │  {desc:<{max_desc}}  │  {filename}")
' "$_DOTHELP_TAG" "$zsh_dir" | fzf --prompt="🔍 Dotfiles Help > " --height=45% --reverse --border --query="$*")

  # If a command was selected, extract the first column and push it to the active Zsh prompt
  if [[ -n "$selected" ]]; then
    local cmd="${selected%% │*}"
    cmd="${cmd%"${cmd##*[![:space:]]}"}" # trim trailing spaces
    print -z "$cmd "
  fi
}
