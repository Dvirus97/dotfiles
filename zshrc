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

# ===== Py =====
alias python=python3
alias py=python
alias pip=pip3

# ===== Aliases =====
alias clr="clear"
alias uvinit="uv init && uv sync && source .venv/bin/activate" # init and venv py project with uv
alias cursor='cursor --classic' # cursor code window not agent
alias claude-free='export ANTHROPIC_BASE_URL="http://0.0.0.0:8082/v1" ANTHROPIC_API_KEY="free" && claude' # claude free mode

# ===== History =====
HISTSIZE=10000              # how many commands to save to the current session
SAVEHIST=10000              # how many commands to save to the file (between sessions)
setopt SHARE_HISTORY        # all terminals share the same history
setopt HIST_IGNORE_DUPS     # don't save duplicate commands in a row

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
#• [ -s path ] (Size). check if the file exists and is not empty (the size is greater than 0 bytes).
#• [ -d path ] (Directory). check if the directory exists.
#• [ -e path ] (Exists). check if the path exists (regardless of whether it is a file or a directory).
#• [ -x path ] (Executable). check if the file exists and has execution permission.
#• [ -L path ] (Symbolic Link). check if the path is a symbolic link.

# source can only read files, so we use process substitution to run the command and replace the <(command) with the output of the command like a temp file.
# <(command) - Process Substitution. it runs the command and replaces the <(command) with the output of the command.

# (...) - run code in a subShell. so all cd and staff are temporary.

# mkdir -p = -p (parent) = create parent directories if they don't exist. if mkdir -p a/b/c it create all tree folders.

# chmod +x <file> = give execute permission to the file.
# chmod = change mode (permissions) of the file.
# +x = add execute permission.

#  mkdir -p "$(dirname "$dest")"  -  $(dirname "$route") = get the directory name of the route. (ex: /home/user/Desktop/file.txt -> /home/user/Desktop)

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
