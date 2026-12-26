# ===== Eza (ls replacement) =====
if command -v eza >/dev/null; then
    # @doc List directory contents with icons and Git status.
    alias ls="eza --icons --git"
    # @doc List directory contents in a detailed column view.
    alias ll="eza -l --icons --git"
    # @doc Display a two-level directory tree with icons and Git status.
    alias llt="eza --tree --level=2 --icons --git"
fi

# ===== Bat (cat replacement) =====
# @doc [bat] Print file contents with syntax highlighting and bat as the cat replacement.
command -v bat >/dev/null && alias cat="bat" 
# bat(cat) -p = print without paging, 
# bat(cat) -n = show line numbers, 
# bat(cat) -A = show all characters (including non-printable), 
# bat(cat) -P = show file path in header, 
# bat(cat) -H = highlight syntax based on file extension

# ===== Python =====
# @doc Run Python through the Python 3 executable.
alias python=python3
# @doc Short alias for the Python 3 executable.
alias py=python
# @doc Run pip through the Python 3 package manager.
alias pip=pip3

# ===== General & Workflow Aliases =====
# @doc Clear the terminal screen.
alias clr="clear"
# @doc Initialize a uv project, sync dependencies, and activate its virtual environment.
alias uvinit="uv init && uv sync && source .venv/bin/activate"
# @doc Open Cursor in classic editor mode instead of agent mode.
alias cursor='cursor --classic'
# @doc Launch stable Visual Studio Code from the application bundle.
alias vscode="/Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin/code"
# @doc Launch VS Code Insiders as the default code editor.
alias code="code-insiders"
# @doc Remove executable permissions from Python and Jupyter files recursively.
alias fixnb='find . \( -name "*.ipynb" -o -name "*.py" \) -exec chmod -x {} + && echo "All Python & Notebook permissions fixed!"'
# @doc Export the current Homebrew packages and apps to the dotfiles Brewfile.
alias brewdump='brew bundle dump --file=~/dotfiles/Brewfile --force --no-vscode --no-mas'
# @doc Open the local dotfiles documentation in the default browser.
alias dotdocs='open ~/dotfiles/docs.html'
# @doc shortcut for dothelp
alias dh=dothelp
alias h=dothelp


# @doc [cd] (zshrc) Navigate directories with Zoxide's smarter directory jumping
