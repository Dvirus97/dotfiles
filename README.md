# Mac Dotfiles & Setup

Personal terminal configuration, shared IDE settings, local AI tooling, macOS system preferences, aliases, and an automated setup script for a new macOS machine.

## Repository Structure

- **`zshrc`** – Core Zsh configuration: PATH exports (deduped with `typeset -U path`), history settings, tool initialization (`atuin`, `starship`, `fzf`, `zoxide`), Homebrew plugins, and sourcing of the modular `zsh/` files.
- **`zsh/`** – Modular Zsh configuration files loaded by `zshrc`:
    - `aliases.zsh` – Terminal shortcuts (`eza`, `bat`, `python`, `code`/`vscode`/`cursor`, `uvinit`, `fixnb`, `brewdump`, `dotdocs`, `dh`).
    - `dotfiles.zsh` – Repository management functions (`dotpush`, `dotadd`, `dotexport`, `link_item`).
    - `dothelp.zsh` – Fuzzy-search cheat sheet of all `@doc`-tagged commands.
    - `tools.zsh` – Daily-use helpers (`pyshare`, `y`, `difflist`, `vscextdump`, `smoke`).
    - `helpers.zsh` – Low-level helpers (`_spinner`, `_run_with_spinner`, `_set_config_var`) used by the Ollama tools.
    - `commands/` – `@doc` cheat sheets for `dothelp`: `git.zsh`, `homebrew.zsh`, `uv.zsh`, `docker.zsh`, `caffeinate.zsh`, `typst.zsh`, `yt-dlp.zsh`, `notes.zsh`. Auto-loaded by `commands/_index.zsh`.
    - `ollama.zsh` – Local AI toolkit: env vars, `oswitch`, `oask`, `gcm`, `ostop`, `owarm`, `odisk`, `ol`/`ops`/`olog`/`ohelp`.
    - `selection.zsh` – Standard macOS `Shift+Arrow` text selection and multi-step `Cmd+Z` / `Cmd+Shift+Z` Undo/Redo.
- **`install.sh`** – Automated bootstrap script that installs Homebrew, Brewfile packages, Bun, Angular CLI, symlinks (driven by `links.conf`), and applies `macos.sh`.
- **`links.conf`** – Symlink manifest for `install.sh`: one `src|dest` line per link. Adding a new config = one line here, no script changes needed.
- **`gitconfig`** – Global Git configuration symlinked to `~/.gitconfig` (LFS filter, user identity, `core.attributesfile`, and the `pandoc` textconv diff driver). Contains no secrets.
- **`gitattributes_global`** – Global Git attributes symlinked to `~/.gitattributes_global`; maps `*.docx diff=pandoc` so Word documents diff as readable Markdown via `pandoc` (installed via `Brewfile`).
- **`macos.sh`** – Automated macOS system preferences (key repeat, Trackpad tap-to-click & 3-finger gestures, Finder list view, Dock auto-hide, Screenshots folder, lock security).
- **`Brewfile`** – Single source of truth for all Homebrew packages: CLI tools, GUI apps, zsh plugins, `@angular/cli`, and `JetBrainsMono Nerd Font`. Each entry has an explanatory comment; run `brewdump` to refresh it.
- **`apps-no-brew.txt`** – Personal catalog of apps not managed automatically (Mac App Store apps like `Slack`, `WhatsApp`, `LinkMyMac`, plus a brainstorm list of GUI apps to consider).
- **`docs.html`** – Interactive visual guide and setup checklist (open in browser via `dotdocs`).
- **`ai-rules/`** – Reusable AI assistant rule files (`global.instructions.md`, `python.instructions.md`), symlinked into `~/.continue/rules`.
- **`continue/`** – [Continue](https://continue.dev) configuration (`config.yaml`) with local Ollama models: main chat/edit model plus fast models for tab autocomplete.
- **`config/`** – Global CLI & terminal tool configurations:
    - `starship.toml` – Prompt styling and theme configuration for Starship.
    - `ruff/ruff.toml` – Global Python linter and formatter rules for Ruff.
    - `yazi/keymap.toml` – Yazi terminal file manager keybindings (`e`/`E` open in VS Code Insiders, `o` reveals in Finder).
    - `ghostty/config.ghostty` – Ghostty terminal configuration (maps `Cmd`/`Option` shortcuts to editor-style escape sequences).
    - `micro/` – `micro` editor bindings (multi-step Undo/Redo via `\x1b[201~` / `\x1b[202~`).
- **`raycast/`** – Raycast exported settings (`.rayconfig`), `Snippets.json`, and `romanian-snippets.json`.
- **`raycast-scripts/`** – Custom Bash/AppleScript commands for Raycast (`first-monitor.sh`, `radio.sh`, `setdisplaybrightness.sh`, `volume-up-small.sh`, `volume-down-small.sh`).
- **Unified Remote (`~/Library/Application Support/Unified Remote/Remotes/Custom/Dvirus Remote/`)** – Custom remote for the Unified Remote app (Lua logic + XML layout). Managed as a **separate Git repository** at `https://github.com/Dvirus97/Dvirus-Remote.git`. Not symlinked into `~/dotfiles` — edit directly in the app's folder and push independently with `git add/commit/push`. To set up on a new Mac, clone the repo into the Custom folder and register the path in the app's Remote Manager (see docs below).
- **`vscode-ide/`** – Unified configuration shared across **VS Code**, **VS Code Insiders**, and **Cursor**:
    - `settings.json` – Global editor settings, formatters, and language preferences.
    - `keybindings.json` – Custom keyboard shortcuts.
    - `chatLanguageModels.json` – Chat model providers (Copilot, LM Studio, OpenRouter Free Router, OpenRouter, Ollama), symlinked to VS Code & Insiders.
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
# 1. Create ~/.private with your secrets FIRST (Git identity + API keys, chmod 600) — never commit it

# 2. Clone this repository
git clone https://github.com/Dvirus97/dotfiles.git ~/dotfiles

# 3. Run the automated installation script (installs Brewfile, Bun, Angular CLI, symlinks & macOS defaults)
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
4. **Install Mac App Store Apps (`mas`):** Sign in to the App Store app first, then:
    ```bash
    mas get 6755784154 803453959 310633997     # LinkMyMac, Slack, WhatsApp
    mas install 6755784154 803453959 310633997
    ```
5. **Download Ollama Models:** The configs (Continue, IDEs, `ollama.zsh`) reference models that are not installed automatically:
    ```bash
    ollama pull qwen4:35b-a3b-dflash2-nvfp4
    ollama pull qwen3.8:27b-mlx
    ollama pull qwen2.5-coder:7b
    ollama pull qwen2.5-coder:1.5b
    ```
6. **Restore Raycast Settings & Snippets:**
    - Open **Raycast**, run **`Import Settings & Data`**, and select the latest `.rayconfig` file inside `~/dotfiles/raycast/`.
    - Run **`Import Snippets`** in Raycast and import `~/dotfiles/raycast/Snippets.json` and `~/dotfiles/raycast/romanian-snippets.json`.
    - Ensure `~/raycast-scripts` is listed under **Raycast Settings -> Extensions -> Script Commands**.
    - Allow **Accessibility** for Raycast (System Settings -> Privacy & Security -> Accessibility) — required by the volume/brightness scripts.
7. **Install Editor Extensions (Optional):**

    ```bash
    # VS Code:
    grep -E -v '^\s*(#|\$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 vscode --install-extension

    # VS Code Insiders:
    grep -E -v '^\s*(#|\$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-vscode.txt | xargs -L 1 code --install-extension

    # Cursor:
    grep -E -v '^\s*(#|\$)' ~/dotfiles/vscode-ide/extensions/extensions-common.txt ~/dotfiles/vscode-ide/extensions/extensions-cursor.txt | xargs -L 1 cursor --install-extension
    ```

8. **Log Out / Restart:** Log out or restart macOS so keyboard repeat and Trackpad settings take full effect.
9. **Remap Modifier Keys (Manual — Bottom-Row Keys):** Open **System Settings -> Keyboard -> Keyboard Shortcuts -> Modifier Keys** and remap per device:
    - **Apple Internal Keyboard / Trackpad:** `Control (^)` -> `Globe (🌐)`, `Option (⌥)` -> `Control (^)`, `Command (⌘)` -> `Option (⌥)`, `Globe (🌐)` -> `Command (⌘)`.
    - **Logitech MX Keys S:** `Control (^)` -> `Command (⌘)`, `Option (⌥)` -> `Control (^)`, `Command (⌘)` -> `Option (⌥)`.

---

## Daily Usage & Maintenance

- **Open Interactive Docs:** Run `dotdocs` to open the visual guide in your browser.
- **Search Commands:** Run `dothelp <term>` (or `dh <term>`) to fuzzy-search every `@doc`-documented command (aliases, functions, `brew`, `uv`, `git`, `ollama`) and load the selection into the prompt.
- **Add New Configs:** Run `dotadd <path-to-file-or-folder>` (then copy the printed `src|dest` line into `links.conf`).
- **Update Brewfile:** Run `brewdump` to save newly installed Homebrew packages without VS Code extensions or Mac App Store apps.
- **Sync VS Code extensions:** Run `vscextdump` to dump the installed VS Code Insiders extension list into `vscode-ide/extensions/extensions-insiders.txt` and diff it against the common list.
- **Sync to GitHub:** Run `dotpush "Commit message"` from anywhere.
- **Syntax Check:** Run `smoke` to syntax-check all zsh files and compile `dothelp.py` (also runs automatically as a git pre-commit hook).
- **Pull Updates on Another Mac:** Run `cd ~/dotfiles && git pull`.

## Local AI Tools (Ollama)

`zsh/ollama.zsh` provides a full local-model workflow (uses `glow` for formatted output):

| Command                   | What it does                                                                                               |
| ------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `oswitch [model] [-p]`    | Switch the active main model (fzf picker when no argument); `-p` saves it permanently in `ollama.zsh`.     |
| `oask "question"`         | Ask the active model; supports piped input (`git status \| oask "..."`).                                   |
| `gcm [-s]`                | Generate a Conventional Commit message from staged changes (`-s` uses `git status`) and optionally commit. |
| `ol` / `ops`              | List installed models / show models currently loaded in RAM.                                               |
| `ostop` / `owarm [model]` | Unload all models / preload a model into RAM with a spinner.                                               |
| `odisk`                   | Show Ollama disk usage and free SSD space.                                                                 |
| `olog`                    | Tail the live Ollama server log.                                                                           |
| `ohelp`                   | Fuzzy-search cheat sheet of the Ollama commands.                                                           |

Env vars: `OLLAMA_KEEP_ALIVE="60m"`, `OLLAMA_CONTEXT_LENGTH="16384"`. Claude Code is routed to the local Ollama server via `ANTHROPIC_BASE_URL="http://localhost:11434"`, `ANTHROPIC_AUTH_TOKEN="ollama"`, and `ANTHROPIC_MODEL="qwen4:35b-a3b-dflash2-nvfp4"`. The same models feed **Continue** (`continue/config.yaml`) and the **Ollama** provider in `vscode-ide/chatLanguageModels.json`.

## ~/.private Example

Create `~/.private` locally (never committed to Git) for sensitive variables:

```bash
export GIT_USER_NAME="username"
export GIT_USER_EMAIL="mail@email.com"

export OPENROUTER_API_KEY="sk-or-v1-..."
export OPENROUTER_COURSE_CODE_API_KEY="sk-or-v1-"
export OPEN_WEATHER_MAP_API_KEY="..."


```
