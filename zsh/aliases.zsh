# ===== Eza (ls replacement) =====
if command -v eza >/dev/null; then
    alias ls="eza --icons --git"
    alias ll="eza -l --icons --git"
    alias llt="eza --tree --level=2 --icons --git"
fi

# ===== Bat (cat replacement) =====
# nicer cat - read file in terminal with colors
command -v bat >/dev/null && alias cat="bat" 
# bat(cat) -p = print without paging, 
# bat(cat) -n = show line numbers, 
# bat(cat) -A = show all characters (including non-printable), 
# bat(cat) -P = show file path in header, 
# bat(cat) -H = highlight syntax based on file extension

# ===== Python =====
alias python=python3
alias py=python
alias pip=pip3

# ===== General & Workflow Aliases =====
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
