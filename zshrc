# ~/.zshrc - Core Terminal Settings

# ===== Environment & PATH =====
export EDITOR="micro"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.bun/bin:$PATH"
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"
export PATH="$PATH:$HOME/.lmstudio/bin"
typeset -U path # Prevent duplicate entries in $PATH when reloading zshrc

# ===== History =====
HISTSIZE=10000              # how many commands to save to the current session
SAVEHIST=10000              # how many commands to save to the file (between sessions)
setopt SHARE_HISTORY        # all terminals share the same history
setopt HIST_IGNORE_DUPS     # don't save duplicate commands in a row

# ===== Shell Tools & Prompt =====
command -v atuin >/dev/null && eval "$(atuin init zsh)"
command -v starship >/dev/null && eval "$(starship init zsh)" # style style Prompt (time, git)
command -v fzf >/dev/null && source <(fzf --zsh) # search (ctrl + r/t)

# @doc [cd] Navigate directories with Zoxide's smarter directory jumping
if command -v zoxide >/dev/null; then
    eval "$(zoxide init zsh)"
    alias cd=z
fi

# ===== Completions =====
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
# command -v ng >/dev/null && source <(ng completion script) # angular 
# Lazy-load Angular CLI completions only when `ng` is actually used
if command -v ng >/dev/null; then
    ng() {
        unfunction ng
        source <(command ng completion script)
        ng "$@"
    }
fi

# ===== Plugins (via Homebrew) =====
if command -v brew >/dev/null; then
    # BREW_PREFIX=$(brew --prefix)
    BREW_PREFIX="$HOMEBREW_PREFIX"
    # Gray autosuggestions
    [ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && \
        source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
         # Colored typing (syntax highlighting - green=good, red=bad)
    [ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
        source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ===== Modular Zsh Files =====
ZSH_CUSTOM_DIR="${DOTFILES_DIR:-$HOME/dotfiles}/zsh"
[ -f "$ZSH_CUSTOM_DIR/helpers.zsh" ] && source "$ZSH_CUSTOM_DIR/helpers.zsh"
[ -f "$ZSH_CUSTOM_DIR/aliases.zsh" ] && source "$ZSH_CUSTOM_DIR/aliases.zsh"
[ -f "$ZSH_CUSTOM_DIR/dotfiles.zsh" ] && source "$ZSH_CUSTOM_DIR/dotfiles.zsh"
[ -f "$ZSH_CUSTOM_DIR/dothelp.zsh" ] && source "$ZSH_CUSTOM_DIR/dothelp.zsh"
[ -f "$ZSH_CUSTOM_DIR/tools.zsh" ] && source "$ZSH_CUSTOM_DIR/tools.zsh"
[ -f "$ZSH_CUSTOM_DIR/selection.zsh" ] && source "$ZSH_CUSTOM_DIR/selection.zsh"
[ -f "$ZSH_CUSTOM_DIR/ollama.zsh" ] && source "$ZSH_CUSTOM_DIR/ollama.zsh"
[ -f "$ZSH_CUSTOM_DIR/uv.zsh" ] && source "$ZSH_CUSTOM_DIR/uv.zsh"
[ -f "$ZSH_CUSTOM_DIR/commands/_index.zsh" ] && source "$ZSH_CUSTOM_DIR/commands/_index.zsh"

# ===== Private Overrides & Keybindings (Must load last) =====
[ -f "$HOME/.private" ] && source "$HOME/.private"

if [[ -o interactive ]]; then
  echo '> "~/.zshrc" loaded ✅ 🎉'
fi
