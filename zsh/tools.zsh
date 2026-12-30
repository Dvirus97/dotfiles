# tools.zsh — daily-use helper functions (share, file manager, diffs, smoke test)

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

# @doc Syntax-check all zsh files and compile dothelp.py (also runs as pre-commit hook)
smoke() {
    zsh "${DOTFILES_DIR:-$HOME/dotfiles}/scripts/smoke.sh"
}