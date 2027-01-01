# MacBook Dotfiles & System Setup — AI Agent Context

## 1. Overview & Architecture

- **Repository:** `~/dotfiles` (GitHub: `Dvirus97/dotfiles`)
- **Core Philosophy:** Everything is symlinked from `$HOME` to `~/dotfiles` via `install.sh`. Any daily change made to symlinked files updates the repository immediately.
- **User Preferences & Constraints:**
    - **Languages:** User operates in English & Hebrew (2 keyboard layouts only — **do NOT suggest adding a 3rd keyboard layout**). Romanian diacritics (`ă, â, î, ș, ț`) are handled via Raycast snippets.
    - **System Behavior:** Prefers macOS-like text editing ergonomics inside the terminal (`Cmd+Z` multi-step undo, `Shift+Arrow` text selection, `Cmd/Option+Arrow` navigation).
    - **Trackpad:** Keeps 3-finger horizontal swipe for Mission Control / Spaces (`TrackpadThreeFingerDrag` MUST remain `false`), Tap-to-click enabled, and 3-finger swipe down for App Exposé.
    - **Spelling & Quotes:** Smart quotes & smart dashes are disabled globally; macOS auto-spelling correction remains **enabled** globally (IDEs/terminals block it internally).

---

## 2. Repository Structure (`~/dotfiles`)

### Core Bootstrap & System Scripts

- **`install.sh`**: Automated setup script for a fresh Mac.
    1. Installs Homebrew & runs `brew bundle` from `Brewfile`.
    2. Links `.gitconfig` and `.gitattributes_global`, then configures Git (`user.name`, `user.email`, `init.defaultBranch main`) using `~/.private` or interactive prompts.
    3. Installs `bun` and global `@angular/cli`.
    4. Backs up existing configs (`.backup`) and creates symlinks for `.zshrc`, `starship.toml`, `ruff.toml`, `yazi/`, `ghostty/config.ghostty`, `micro/`, `raycast-scripts/`, Continue (`config.yaml` + `ai-rules/` -> `~/.continue/rules`), `chatLanguageModels.json` (VS Code & Insiders), and shared IDE configs (`settings.json`, `keybindings.json`, `snippets/`).
    5. Executes `macos.sh`.
- **`macos.sh`**: Automated `defaults write` & `PlistBuddy` macOS preferences:
    - **Keyboard:** Key repeat rate `KeyRepeat = 2` with longer delay `InitialKeyRepeat = 30` (current values; the user tunes these over time), `ApplePressAndHoldEnabled = false` (enables key repeat for coding/Vim/Yazi), `AppleKeyboardUIMode = 3` (Full Keyboard Access with `Tab`/`Space`), smart quotes/dashes disabled.
    - **Trackpad:** Tap-to-click enabled, 3-finger drag disabled (preserves 3-finger Spaces swipe), 3-finger swipe down enabled for App Exposé (`showAppExposeGestureEnabled = true`).
    - **Finder:** Show all file extensions, show hidden files, default to List View (`Nlsv`) with large icons (`32px`) and large text (`16pt`) in both `ListViewSettings` and `ExtendedListViewSettingsV2`, folders on top, path bar & POSIX title path enabled.
    - **Dialogs & Screenshots:** Expanded Save/Print panels by default, default save to local disk (not iCloud), screenshots saved as shadowless PNGs to `~/Desktop/Screenshots`.
    - **Dock & Security:** Auto-hide Dock with zero delay (`autohide-delay = 0`), disable recent apps in Dock, disable Spaces auto-rearrange, immediate password/Touch ID on screen lock.
    - **Modifier Keys (manual, no `defaults write`):** The script's final `echo`s print the manual remap steps. The user remaps the bottom-row keys per device (Apple Internal: Ctrl->Globe, Option->Ctrl, Cmd->Option, Globe->Cmd; Logitech MX Keys S: Ctrl->Cmd, Option->Ctrl, Cmd->Option). Never script this; only document it.
- **`Brewfile`**: Single source of truth for all Homebrew packages — CLI tools, GUI casks, zsh plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`), `@angular/cli`, and `JetBrainsMono Nerd Font`. Each entry has an explanatory comment; **do not duplicate the package list in docs**. Notable dependencies used elsewhere: `glow` (renders `oask`/`gcm` output), the zsh plugins (loaded by `zshrc`), `fzf` (used by `dothelp`/`oswitch`).
- **`apps-no-brew.txt`**: Personal catalog of apps NOT managed by the Brewfile — Mac App Store apps (`LinkMyMac`, `Slack`, `WhatsApp`) and a brainstorm list of GUI apps to consider.
- **`gitconfig`** -> `~/.gitconfig`: Global Git config (LFS filter, `user.name`/`user.email`, `core.attributesfile = ~/.gitattributes_global`, and the `diff "pandoc"` textconv filter `pandoc --to=markdown` with `prompt = false`). No secrets/tokens — credentials live in `~/.private` or the OS keychain.
- **`gitattributes_global`** -> `~/.gitattributes_global`: Maps `*.docx diff=pandoc`, so `git diff` on Word documents renders readable Markdown via `pandoc` (installed through `Brewfile`) out-of-the-box on any new Mac.
- **`README.md`** & **`docs.html`**: Full documentation and an interactive RTL Hebrew browser guide (5 tabs + persistent `localStorage` setup checklist), opened via `dotdocs`.

---

## 3. Terminal & Zsh Setup (`zshrc` + `zsh/`)

`~/dotfiles/zshrc` is minimal and modular. It sets `EDITOR="micro"`, configures `PATH` (`~/.local/bin`, `~/.bun/bin`, Antigravity, LM Studio) with `typeset -U path` (dedupes PATH on reload), sets history options (`SHARE_HISTORY`, `HIST_IGNORE_DUPS`, `HISTSIZE`/`SAVEHIST = 10000`), initializes `atuin`, `starship`, `fzf`, `zoxide` (`cd` aliased to `z`), loads Homebrew plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`), sources `zsh/*.zsh` (`aliases`, `functions`, `selection`, `ollama`, `uv`, `git`) **at the end** so plugins do not override custom keybindings, and loads `~/.private` last.

### Modular Zsh Files (`~/dotfiles/zsh/`)

1. **`zsh/aliases.zsh`**:
    - `ls` / `ll` / `llt` -> `eza --icons --git` (and tree level 2)
    - `cat` -> `bat` (use `\cat` when raw output like `cat -v` is needed)
    - `clr` -> `clear`, `python` / `py` -> `python3`, `pip` -> `pip3`
    - `uvinit` -> `uv init && uv sync && source .venv/bin/activate`
    - `code` -> `code-insiders` (VS Code Insiders)
    - `vscode` -> `/Applications/Visual Studio Code.app/.../code` (Stable VS Code)
    - `cursor` -> `cursor --classic`
    - `fixnb` -> Strips accidental executable permissions (`chmod -x`) from `.py` and `.ipynb` files
    - `brewdump` -> `brew bundle dump --file=~/dotfiles/Brewfile --force --no-vscode --no-mas`
    - `vscextdump` -> dumps installed VS Code Insiders extensions to `vscode-ide/extensions/extensions-insiders.txt` and diffs against the common list
    - `dotdocs` -> `open ~/dotfiles/docs.html`
    - `dh` -> Shortcut for `dothelp`
2. **`zsh/dotfiles.zsh`**: Repository management functions.
    - `dotpush "msg"` -> Stages, commits, and pushes `~/dotfiles` to GitHub from any directory.
    - `dotadd <path>` -> Safely moves a file/folder from `$HOME` into `~/dotfiles`, creates a symlink back, and prints the exact `src|dest` line to add to `links.conf`.
    - `link_item <src> <dest>` -> Creates/replaces a symlink; backs up existing real files to `.backup` first (used by `install.sh` and `dotadd`).
    - `dotexport` -> Exports all clean text configs/scripts from `~/dotfiles` into `~/Desktop/dotfiles-all.txt` using an `excludes` array (skips dotfiles, `*.rayconfig`, `docs.html`, `cspell-words.txt`, `links.conf`, `config/micro/buffers`, `config/micro/backups`, `extensions-insiders.txt`).
3. **`zsh/dothelp.zsh`**: Fuzzy-search cheat sheet of all `@doc`-tagged commands.
    - `dothelp [term]` -> Fuzzy-searches (fzf) all `# @doc`-tagged commands across `zsh/*.zsh` and `zsh/commands/*.zsh` and pushes the selected command into the prompt.
4. **`zsh/tools.zsh`**: Daily-use helper functions.
    - `pyshare [port]` -> Starts `python3 -m http.server` and copies the local LAN URL (`en0`) to clipboard.
    - `y` -> Yazi wrapper that changes the shell's working directory on exit (`q`).
    - `difflist <file-a> <file-b>` -> Compares two files line by line, ignoring comments and blank lines.
    - `vscextdump` -> Dumps installed VS Code Insiders extensions and diffs against the common list.
    - `smoke` -> Syntax-checks all zsh files and compiles `dothelp.py` (also runs automatically as a git pre-commit hook via `scripts/pre-commit`).
5. **`zsh/helpers.zsh`** (loaded explicitly by `zshrc` and by `ollama.zsh`):
    - `_spinner <pid> <msg>` -> Animated spinner while a PID is alive.
    - `_run_with_spinner <msg> <cmd...>` -> Runs a command in background with spinner, captures output to a temp file, prints it on success (Ctrl+C safe).
    - `_set_config_var <file> <key> <value>` -> Safely rewrites a `KEY="value"` line in a config file (used by `oswitch -p`).
6. **`zsh/commands/`**: `@doc` cheat sheets auto-loaded by `commands/_index.zsh`:
    - `git.zsh` -> Common git commands; `githelp` and `gdiff` aliases.
    - `homebrew.zsh` -> Common brew commands.
    - `uv.zsh` -> Common uv commands; `uvhelp` alias.
    - `docker.zsh` -> Common docker commands.
    - `caffeinate.zsh` ->caffeinate wrapper commands.
    - `typst.zsh` -> Typst document commands.
    - `yt-dlp.zsh` -> yt-dlp download commands; `ythelp` alias.
    - `notes.zsh` -> Reference cheat sheet for `bat` flags, Zsh test operators, and parameter expansion.
7. **`zsh/ollama.zsh`**: Local AI toolkit (main model default: `qwen4:35b-a3b-dflash2-nvfp4`):
    - Env: `OLLAMA_KEEP_ALIVE="60m"`, `OLLAMA_CONTEXT_LENGTH="16384"`, plus Claude Code routing (`ANTHROPIC_BASE_URL="http://localhost:11434"`, `ANTHROPIC_AUTH_TOKEN="ollama"`, `ANTHROPIC_MODEL="qwen4:35b-a3b-dflash2-nvfp4"`).
    - `oswitch [model] [-p|--permanent]` -> Switch active model (fzf picker without argument); `-p` persists the choice into `ollama.zsh`, then offers to unload & warm up the new model.
    - `ol` / `ops` / `olog` -> List installed models / models loaded in RAM / live server log.
    - `ostop` -> Unload all models from RAM/GPU.
    - `owarm [model]` -> Preload a model into RAM with spinner.
    - `odisk` -> Ollama disk usage + free SSD space.
    - `oask "q"` -> Ask the active model (supports piped input, e.g. `git status | oask "..."`); output rendered via `glow`.
    - `gcm [-s|--status]` -> Generate a Conventional Commit message from staged changes (or `git status -s` with `-s`) and optionally commit.
    - `ohelp` -> `dothelp ollama.zsh` cheat sheet.
8. **`zsh/selection.zsh`**:
    - Implements standard desktop text selection (`Shift+Arrow`, `Option+Shift+Arrow`, `Cmd+Shift+Arrow`), region deletion on `Backspace`, and multi-step `undo` (`^[[201~`) / `redo` (`^[[202~`) in Zsh line editor (sequences sent by Ghostty for `Cmd+Z` / `Cmd+Shift+Z`).

---

## 4. App Configurations (`config/`, `continue/`, `ai-rules/`, `vscode-ide/`, `raycast/`)

### Ghostty (`~/dotfiles/config/ghostty/config.ghostty`)

Maps macOS `Cmd` and `Option` shortcuts into terminal escape sequences so Zsh and `micro` behave like standard GUI editors:

- `cmd+z=text:\x1b[201~` & `cmd+shift+z=text:\x1b[202~` (Multi-step Undo/Redo in Zsh & `~/.config/micro/bindings.json`)
- `cmd+y=text:\x19`, `cmd+s=text:\x13`, `cmd+a=text:\x01`, `cmd+f=text:\x06` (`Ctrl` equivalents for `micro`)
- `alt+left=esc:b`, `alt+right=esc:f`, `cmd+left=text:\x01`, `cmd+right=text:\x05`, `alt+backspace=text:\x17`
- `cmd+shift+left=text:\x1b[1;9D`, `cmd+shift+right=text:\x1b[1;9C`
- _(Note: `Cmd+C` and `Cmd+V` are intentionally left untouched for native clipboard copy/paste)._

### Micro (`~/dotfiles/config/micro/`)

- `bindings.json` maps the same `\x1b[201~` / `\x1b[202~` sequences to `Undo` / `Redo` for multi-step undo/redo inside the `micro` editor.

### Yazi (`~/dotfiles/config/yazi/keymap.toml`)

- `e` -> Open selected file in VS Code Insiders; `E` -> Open current folder in VS Code Insiders; `o` -> Reveal selected item in Finder.

### Continue & AI Rules (`~/dotfiles/continue/` & `~/dotfiles/ai-rules/`)

- **`continue/config.yaml`**: Local Ollama models for Continue — `Qwen4:35b-a3b` (chat/edit/apply), `Qwen 3.8 27B` (agent & chat), `Qwen 2.5 Coder 7B` & `1.5B` (autocomplete). Symlinked to `~/.continue/config.yaml`.
- **`ai-rules/`**: `global.instructions.md` (macOS & dev workflow rules) and `python.instructions.md` (uv, ruff, Pylance, clean architecture). Symlinked to `~/.continue/rules`.

### Shared IDE Config (`~/dotfiles/vscode-ide/`)

- Single source of truth symlinked to **VS Code**, **VS Code Insiders**, and **Cursor**:
    - `settings.json`, `keybindings.json`, `snippets/` (`consoleLog`, `python`, `singelton`, `typescriptreact`), `cspell-words.txt`, and `extensions/` lists (`extensions-common.txt`, `extensions-vscode.txt`, `extensions-cursor.txt`).
    - `chatLanguageModels.json` (symlinked to VS Code & Insiders only): Copilot, LM Studio (local `qwen3.6:35b`), OpenRouter Free Router, OpenRouter, and the local **Ollama** provider (`http://127.0.0.1:11434`).

### Raycast (`~/dotfiles/raycast/` & `~/dotfiles/raycast-scripts/`)

- **`raycast/`**: Full `.rayconfig` backup, `Snippets.json` (personal links/emails/phone), and `romanian-snippets.json` (`;a`->`ă`, `;aa`->`â`, `;i`->`î`, `;s`->`ș`, `;t`->`ț` + uppercase).
- **`raycast-scripts/`**: Custom Bash/AppleScript commands (`first-monitor.sh` for Fire TV toggle, `radio.sh` for Glglz radio + volume control, `setdisplaybrightness.sh`, `volume-up-small.sh`, `volume-down-small.sh`).
- **Unified Remote**: Custom remote at `~/Library/Application Support/Unified Remote/Remotes/Custom/Dvirus Remote/` (Lua logic + XML layout). Managed as a **separate Git repository** at `https://github.com/Dvirus97/Dvirus-Remote.git`. Not symlinked into `~/dotfiles` — edit and push independently from the app's folder. On a new Mac: clone the repo into the Custom folder and register the path via Remote Manager (right-click tray icon → Remotes → Open Manager → `+` → Custom → add the path).

---

## 5. Rules for AI Agent Assisting in This Repo

1. **Adding New Configs:** Always use or follow the `dotadd` pattern (move to `~/dotfiles`, symlink to `$HOME`, and add a `src|dest` line to `links.conf`).
2. **Modifying `zshrc`:** Keep `zshrc` lean. Put aliases in `zsh/aliases.zsh`, repo-management functions in `zsh/dotfiles.zsh`, daily helpers in `zsh/tools.zsh`, and keybindings in `zsh/selection.zsh`. New `@doc` cheat sheets go in `zsh/commands/` (auto-loaded by `_index.zsh`). Ensure `zsh/*.zsh` stays at the bottom of `zshrc` after plugins.
3. **Modifying `macos.sh`:** Never enable `TrackpadThreeFingerDrag` or `NSAutomaticSpellingCorrectionEnabled -bool false`. Keep Finder List View icon/text sizes at `32`/`16`.
4. **Documentation Sync:** Whenever adding/changing aliases, functions, or system behaviors, remind the user or update `README.md`, `AGENTS.md`, and `docs.html` accordingly, then commit via `dotpush`.
5. **Sensitive Data:** Never commit secrets, tokens, or personal credentials to `~/dotfiles`; place them in `~/.private` (sourced automatically by `zshrc`).
6. **Self-Documenting Commands:** New aliases/functions should carry a `# @doc Description` (or `# @doc [cmd] Description`) comment so they appear in `dothelp`.
