# Mac Dotfiles & Setup

Personal terminal configuration, shared IDE settings, aliases, and automated setup script for a new macOS machine.

## Repository Structure

- **`zshrc`** – Zsh configuration, PATH exports, aliases, plugins, and helper functions (`dotpush`, `dotadd`, `y`).
- **`install.sh`** – Automated bootstrap script that installs Homebrew, CLI tools, Nerd Fonts, and creates symlinks.
- **`config/`** – Global CLI & terminal tool configurations:
    - `starship.toml` – Prompt styling and theme configuration for Starship.
    - `ruff/ruff.toml` – Global Python linter and formatter rules for Ruff.
    - `yazi/` – Yazi terminal file manager keybindings (`keymap.toml`).
    - `ghostty/` – Ghostty terminal configuration (`config.ghostty`).
- **`raycast/`** – Raycast exported settings (`backup.rayconfig`) and installed extensions list (`extensions.txt`).
- **`raycast-scripts/`** – Custom Bash/AppleScript commands for Raycast.
- **`vscode-ide/`** – Unified configuration shared across **VS Code**, **VS Code Insiders**, and **Cursor**:
    - `settings.json` – Global editor settings, formatters, and language preferences.
    - `keybindings.json` – Custom keyboard shortcuts.
    - `snippets/` – Shared code snippets (`global`, `python`, `typescript`, `typescriptreact`).
    - `cspell-words.txt` – Personal spell-checker dictionary.
    - `extensions/` – Curated extension lists (`extensions-common.txt`, `extensions-vscode.txt`, `extensions-cursor.txt`).

---

## Setting Up a New Mac

### 1. Prerequisite: Install Git (Xcode Command Line Tools)

On a brand-new Mac, `git` is not installed by default. Open the Terminal and run:

```bash
xcode-select --install
```

_(Follow the pop-up prompt to complete the installation before proceeding)._

### 2. Clone & Run Setup

Once `git` is ready, run these commands:

```bash
# 1. Clone this repository
git clone https://github.com/Dvirus97/dotfiles.git ~/dotfiles

# 2. Run the installation script
chmod +x ~/dotfiles/install.sh && ~/dotfiles/install.sh
```

### 3. Final Manual Steps After Installation

1. **GitHub Login:** Run `gh auth login` in the terminal to authenticate your GitHub account.
2. **Terminal Font:** Open your Terminal settings and set the font to **`JetBrainsMono Nerd Font`** (so icons render properly).
3. **Install GUI Apps (Optional):**
    - if needed and not installed already

    ```bash
    brew install --cask cursor visual-studio-code visual-studio-code@insiders lm-studio claude-code
    ```

    _(Install **Antigravity** and **Antigravity IDE** manually if needed)._

4. **Restore Raycast Settings & Extensions:**
    - Open **Raycast**, run **`Import Settings & Data`**, and select `~/dotfiles/raycast/backup.rayconfig` to restore all extensions, hotkeys, and snippets.
    - Ensure `~/raycast-scripts` is listed under **Raycast Settings -> Extensions -> Script Commands**.

5. **Install all packages, casks, and fonts from Brewfile**

    ```bash
    # install from brewfile
    brew bundle --file=~/dotfiles/Brewfile

    # save new brewfile
    brew bundle dump --file=~/dotfiles/Brewfile --force --no-vscode
    ```

6. **Install Editor Extensions (Optional):**

    ```bash
    # VS Code:
    grep -E -v '^\s*(#|$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 vscode --install-extension

    # VS Code Insiders:
    grep -E -v '^\s*(#|$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 code --install-extension

    # Cursor:
    grep -E -v '^\s*(#|$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-cursor.txt | xargs -L 1 cursor --install-extension
    ```

7. **Reload:** Restart the terminal or run `source ~/.zshrc`.

---

## Daily Usage

### Adding New Configs (`dotadd`)

To safely move a new config file or folder into `~/dotfiles` and replace it with a symlink automatically:

```bash
dotadd <path-to-file-or-folder>
```

_(Remember to paste the printed `link_item` line into `install.sh` afterward)._

### Save Brew Packages

```bash
brew bundle dump --file=~/dotfiles/Brewfile --force --no-vscode
```

### Syncing Changes to GitHub (`dotpush`)

Since all configs are symlinked, you can edit them normally from anywhere. To commit and push all updates to GitHub:

```bash
dotpush "Optional commit message"
```

To pull updates onto another Mac:

```bash
cd ~/dotfiles && git pull
```

## ~/.private - Example

```
# Git identity
export GIT_USER_NAME="username"
export GIT_USER_EMAIL="mail@email.com"
```
