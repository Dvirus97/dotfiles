# ~/.zshrc - Terminal Settings

# ===== PATH =====
export PATH="$HOME/.local/bin:$PATH" # Local bin
export PATH="$HOME/.bun/bin:$PATH" # Bun
export PATH="$HOME/.antigravity/antigravity/bin:$PATH" # Antigravity CLI
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH" # Antigravity IDE
export PATH="$PATH:$HOME/.lmstudio/bin" # LM Studio CLI


# ===== Atuin (advanced local history) =====
command -v atuin >/dev/null && eval "$(atuin init zsh)"

# ===== Completions =====
# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
# Load Angular CLI autocompletion
command -v ng >/dev/null && source <(ng completion script)

# ===== Starship =====
# style terminal prompt (time, git, python/venv)
command -v starship >/dev/null && eval "$(starship init zsh)"

# ===== Zoxide =====
# remember where you were, and jump to folders
if command -v zoxide >/dev/null; then
    eval "$(zoxide init zsh)"
    alias cd=z
fi

# ===== Fzf =====
# fuzzy finder - search files, history, etc. (ctrl + r / t)
#?# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
#?# source <(fzf --style full --zsh)
command -v fzf >/dev/null && source <(fzf --zsh)

# ===== Eza =====
# list files and directories - icons, git status, tree view
if command -v eza >/dev/null; then
    alias ls="eza --icons --git"
    alias ll="eza -l --icons --git"
    alias llt="eza --tree --level=2 --icons --git"
fi

# ===== Bat =====
# nicer cat - read file in terminal with colors
command -v bat >/dev/null && alias cat="bat" 
# bat(cat) -p = print without paging, 
# bat(cat) -n = show line numbers, 
# bat(cat) -A = show all characters (including non-printable), 
# bat(cat) -P = show file path in header, 
# bat(cat) -H = highlight syntax based on file extension

# ===== Py =====
alias python=python3
alias py=python
alias pip=pip3

# ===== Aliases =====
alias clr="clear"
alias uvinit="uv init && uv sync && source .venv/bin/activate" # init and venv py project with uv
alias cursor='cursor --classic' # cursor code window not agent
alias vscode="/Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin/code"
alias code="code-insiders"
alias claude-free='export ANTHROPIC_BASE_URL="http://0.0.0.0:8082/v1" ANTHROPIC_API_KEY="free" && claude' # claude free mode
# remove execute permission from all Python & Notebook files in the current directory and subdirectories
alias fixnb='find . \( -name "*.ipynb" -o -name "*.py" \) -exec chmod -x {} + && echo "All Python & Notebook permissions fixed!"'
alias brewdump='brew bundle dump --file=~/dotfiles/Brewfile --force --no-vscode'
alias dotdocs='open ~/dotfiles/docs.html'

# ===== History =====
HISTSIZE=10000              # how many commands to save to the current session
SAVEHIST=10000              # how many commands to save to the file (between sessions)
setopt SHARE_HISTORY        # all terminals share the same history
setopt HIST_IGNORE_DUPS     # don't save duplicate commands in a row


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
    mkdir -p "$(dirname "$dest")" # create folder and nested folders if they don't exist
    mv "$full_target" "$dest"
    ln -s "$dest" "$full_target"

    # 5. Format clean paths with variables for install.sh
    local install_src="\$DOTFILES_DIR/$rel_path"
    local install_dest="\$HOME/${full_target#$HOME/}"


    echo "✅ Success!"
    echo "   Moved:  $full_target -> $dest"
    echo "   Linked: $full_target -> $dest"
    echo ""
    echo "📋 Copy this line into your ~/dotfiles/install.sh:"
    echo "link_item \"$install_src\" \"$install_dest\""
}

pyshare() {
  local port=${1:-8000}
  local url="http://$(ipconfig getifaddr en0):$port"
  echo "$url" | pbcopy
  echo "Copied & Running: $url"
  python3 -m http.server "$port"
}

# Yazi file manager wrapper (changes directory on exit)
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}
export EDITOR="micro"

# ===== PLUGINS (via Homebrew) =====
if command -v brew >/dev/null; then
    BREW_PREFIX=$(brew --prefix)
    # Gray autosuggestions
    [ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && \
        source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
    # Colored typing (syntax highlighting - green=good, red=bad)
    [ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
        source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ===== Private / Local Overrides =====
[ -f "$HOME/.private" ] && source "$HOME/.private"


#################################
# =====  Explain Terminal =====
#################################

#   # show path content in terminal
# echo $PATH | tr ':' '\n'
# echo $PATH

#   # add folders to path
#   # echo = print , >> = add to file (no override), '' = create str not command 
#   # : = separator between values in $PATH
#   # $HOME = /Users/dvirus
#   # $PATH = current (old) PATH value
#   # export = available also from terminal
# echo 'export PATH="$HOME/my-tools:$PATH"' >> ~/.zshrc

#   # redirect error to /dev/null (ignore it)
#   # 2 = error, > = redirect, /dev/null = ignore
# <command> 2>/dev/null || <alternative command>

#• [ ] - this is a short IF statement.
#• && - this is a short AND statement. 
#• [ -f path ] (File). check if the file exists and is a regular file (not a directory).
#• [ -L path ] (Symbolic Link). check if the path is a symbolic link.
#• [ -e path ] (Exists). check if the path exists (regardless of whether it is a file or a directory).
#• [ -z path ] (String). check if the string is empty (zero length)
#• [ -d path ] (Directory). check if the directory exists.
#• [ -s path ] (Size). check if the file exists and is not empty (the size is greater than 0 bytes).
#• [ -x path ] (Executable). check if the file exists and has execution permission.


# source can only read files, so we use process substitution to run the command and replace the <(command) with the output of the command like a temp file.
# <(command) - Process Substitution. it runs the command and replaces the <(command) with the output of the command.

# (...) - run code in a subShell. so all cd and staff are temporary.

# mkdir -p = -p (parent) = create parent directories if they don't exist. if mkdir -p a/b/c it create all tree folders.

# chmod +x <file> = give execute permission to the file.
# chmod = change mode (permissions) of the file.
# +x = add execute permission.
# -x = remove execute permission.

#  mkdir -p "$(dirname "$dest")"  -  $(dirname "$route") = get the directory name of the route. (ex: /home/user/Desktop/file.txt -> /home/user/Desktop)

# pwd = print working directory. (current folder path)

# "${var#pattern}"  -  Remove the shortest match of pattern from the beginning of var. (ex: var="/home/user/Desktop/file.txt" , ${var#*/} = "home/user/Desktop/file.txt" , ${var#*/} = "user/Desktop/file.txt" , ${var#*/} = "Desktop/file.txt" , ${var#*/} = "file.txt")
# "${var##pattern}" - Remove the longest  match of pattern from the beginning of var. (ex: var="/home/user/Desktop/file.txt" , ${var##*/} = "file.txt")
# "${var%pattern}"  -  Remove the shortest match of pattern from the end       of var. (ex: var="/home/user/Desktop/file.txt" , ${var%.*} = "/home/user/Desktop/file")
# "${var%%pattern}" - Remove the longest  match of pattern from the end       of var. (ex: var="/home/user/Desktop/file.txt" , ${var%%.*} = "/home/user/Desktop/file")

# (cd ~/dotfiles && find . -maxdepth 4 -not -path '*/.*' -type f | sort | while read -r f; do echo "=== FILE: $f ==="; cat "$f"; echo ""; done) > ~/Desktop/dotfiles-all.txt



# ===== PLUGINS =====
#   # download plugins 
# brew install zsh-autosuggestions zsh-syntax-highlighting atuin
# brew install starship zoxide fzf eza bat uv
# brew install --cask font-jetbrains-mono-nerd-font
# if you want - install : bun (from web/curl), Angular CLI (ng) (from npm/bun), cursor (from web/brew), antigravity (from web/brew), antigravity-ide (from web/brew), lmstudio (from web/brew), claude code (for claude code free) (from web/brew)
# brew install --cask cursor 
# brew install --cask lm-studio
# brew install --cask claude-code
# bun install -g @angular/cli  (npm install -g @angular/cli)
# antigravity web install



#################################
# =====  Old Stuff =====
#################################

# ===== Oh My Zsh =====
# Path to your Oh My Zsh installation.
# export ZSH="$HOME/.oh-my-zsh"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time
# zstyle ':omz:update' frequency 13 # (auto update in days)

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# plugins=(git zsh-autosuggestions zsh-syntax-highlighting npm bun ng web-search aliases)

# source $ZSH/oh-my-zsh.sh
