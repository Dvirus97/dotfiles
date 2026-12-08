# Mac Dotfiles & Setup

Personal terminal configuration, shared IDE settings, macOS system preferences, aliases, and automated setup script for a new macOS machine.

## Repository Structure

- **`zshrc`** – Core Zsh configuration, PATH exports, tool initializations, and plugins.
- **`zsh/`** – Modular Zsh configuration files loaded by `zshrc`:
    - `aliases.zsh` – Terminal shortcuts (`eza`, `bat`, `python`, `cursor`, `claude-free`, `dotdocs`).
    - `functions.zsh` – Custom helper functions (`dotpush`, `dotadd`, `dotexport`, `pyshare`, `y`).
    - `selection.zsh` – Standard macOS `Shift+Arrow` text selection and multi-step `Cmd+Z` / `Cmd+Shift+Z` Undo/Redo.
    - `notes.zsh` – Personal shell reference notes and parameter expansion cheat sheet.

* **`install.sh`** – Automated bootstrap script that installs Homebrew, Brewfile packages, Bun, Angular CLI, symlinks, and applies `macos.sh`.
* **`macos.sh`** – Automated macOS system preferences (fast key repeat, Trackpad tap-to-click & 3-finger swipe, Finder list view, Dock auto-hide, Screenshots folder).
* **`Brewfile`** – Declarative list of CLI tools (`brew`), GUI apps (`cask`), and `JetBrainsMono Nerd Font`.
* **`docs.html`** – Interactive visual guide and setup checklist (open in browser via `dotdocs`).
* **`config/`** – Global CLI & terminal tool configurations:
    - `starship.toml` – Prompt styling and theme configuration for Starship.
    - `ruff/ruff.toml` – Global Python linter and formatter rules for Ruff.
    - `yazi/` – Yazi terminal file manager keybindings (`keymap.toml`).
    - `ghostty/` – Ghostty terminal configuration (`config.ghostty`).
* **`raycast/`** – Raycast exported settings (`.rayconfig`), installed extensions list (`extensions.txt`), `Snippets.json`, and `romanian-snippets.json`.
* **`raycast-scripts/`** – Custom Bash/AppleScript commands for Raycast (`first-monitor.sh`, `radio.sh`, `setdisplaybrightness.sh`, `volume-up-small.sh`, `volume-down-small.sh`).
* **`vscode-ide/`** – Unified configuration shared across **VS Code**, **VS Code Insiders**, and **Cursor**:
    - `settings.json` – Global editor settings, formatters, and language preferences.
    - `keybindings.json` – Custom keyboard shortcuts.
    - `snippets/` – Shared code snippets (`consoleLog`, `python`, `singelton`, `typescriptreact`).
    - `cspell-words.txt` – Personal spell-checker dictionary.
    - `extensions/` – Curated extension lists (`extensions-common.txt`, `extensions-vscode.txt`, `extensions-cursor.txt`).

---

## Setting Up a New Mac

### 1. Prerequisite: Install Git (Xcode Command Line Tools)

On a brand-new Mac, `git` is not installed by default. Open Terminal and run:

```bash
xcode-select --install
```

_(Follow the pop-up prompt to complete the installation before proceeding)._

### 2. Clone & Run Automated Setup

Once `git` is ready, run these commands:

```bash
# 1. Clone this repository
git clone https://github.com/Dvirus97/dotfiles.git ~/dotfiles

# 2. Run the automated installation script (installs Brewfile, Bun, Angular CLI, symlinks & macOS defaults)
chmod +x ~/dotfiles/install.sh && ~/dotfiles/install.sh
```

### 3. Final Manual Steps After Installation

1. **GitHub Login:** Run `gh auth login` in the terminal to authenticate your GitHub account.
2. **Terminal Font:** Open your Terminal settings (if using default Terminal.app) and set the font to **`JetBrainsMono Nerd Font`**.
3. **Install Extra GUI Apps (Optional):**
    ```bash
    brew install --cask cursor visual-studio-code@insiders lm-studio claude-code
    ```
    _(Install **Antigravity** and **Antigravity IDE** manually if needed)._
4. **Restore Raycast Settings & Snippets:**
    - Open **Raycast**, run **`Import Settings & Data`**, and select the `.rayconfig` file inside `~/dotfiles/raycast/`.
    - Run **`Import Snippets`** in Raycast and import `~/dotfiles/raycast/Snippets.json` and `~/dotfiles/raycast/romanian-snippets.json`.
    - Ensure `~/raycast-scripts` is listed under **Raycast Settings -> Extensions -> Script Commands**.
5. **Install Editor Extensions (Optional):**

    ```bash
    # VS Code:
    grep -E -v '^\s*(#|\$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 vscode --install-extension

    # VS Code Insiders:
    grep -E -v '^\s*(#|\$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 code --install-extension

    # Cursor:
    grep -E -v '^\s*(#|\$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-cursor.txt | xargs -L 1 cursor --install-extension
    ```

6. **Log Out / Restart:** Log out or restart macOS so keyboard repeat and Trackpad settings take full effect.

---

## Daily Usage & Maintenance

- **Open Interactive Docs:** Run `dotdocs` to open the visual guide in your browser.
- **Add New Configs:** Run `dotadd <path-to-file-or-folder>` (then copy the printed `link_item` line into `install.sh`).
- **Update Brewfile:** Run `brewdump` to save newly installed Homebrew packages without VS Code extensions.
- **Sync to GitHub:** Run `dotpush "Commit message"` from anywhere.
- **Pull Updates on Another Mac:** Run `cd ~/dotfiles && git pull`.

## ~/.private Example

Create `~/.private` locally (never committed to Git) for sensitive variables:

```bash
export GIT_USER_NAME="username"
export GIT_USER_EMAIL="mail@email.com"

export OPENROUTER_API_KEY="sk-or-v1-..."

```
