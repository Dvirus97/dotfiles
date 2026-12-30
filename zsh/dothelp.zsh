# dothelp.zsh — searchable cheat sheet of all @doc-tagged commands

# Configuration tag for self-documenting dotfiles (JSDoc style)
_DOTHELP_TAG="@doc"

# @doc Search documented commands and load the selected one into the active prompt
dothelp() {
  local zsh_dir="${DOTFILES_DIR:-$HOME/dotfiles}/zsh"

  # Detect the terminal width robustly: tput fails when $TERM is unset, and the
  # zsh COLUMNS param is 0 until a resize. Query a pseudo-TTY with `stty size`,
  # falling back to tput and finally to 120.
  local cols=${COLUMNS:-0}
  if (( cols == 0 )); then
    cols=$( { stty size 2>/dev/null || stty size /dev/tty 2>/dev/null || tput cols 2>/dev/null; } | awk '{print $2}')
  fi
  (( cols > 20 )) || cols=120

  local selected=$(DOTHHELP_COLS=$(( cols - 2 )) python3 "$zsh_dir/dothelp.py" "$_DOTHELP_TAG" "$zsh_dir" | fzf --prompt="🔍 Dotfiles Help > " --height=45% --reverse --border --query="$*")

  # If a command was selected, extract the first column and push it to the active Zsh prompt
  if [[ -n "$selected" ]]; then
    local cmd="${selected%% │*}"
    cmd="${cmd%"${cmd##*[![:space:]]}"}" # trim trailing spaces
    print -z "$cmd "
  fi
}