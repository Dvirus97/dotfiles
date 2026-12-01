# Mac Dotfiles & Setup

Personal terminal configuration, aliases, and automated setup script for a new macOS machine.

## What's Inside?

* **`zshrc`** – Zsh configuration, PATH exports, aliases, and plugin setups.
* **`starship.toml`** – Prompt styling and theme configuration for Starship.
* **`install.sh`** – Automated bootstrap script that installs Homebrew, CLI tools, apps, Nerd Fonts, and creates symlinks.

---

## Setting Up a New Mac

### Prerequisite: Install Git (Xcode Command Line Tools)
On a brand-new Mac, `git` is not installed by default. Open the Terminal and run:

```bash
xcode-select --install
```
*(Follow the pop-up prompt to complete the installation before proceeding).*

### Clone & Run Setup
Once `git` is ready, run these two commands:

```bash
# 1. Clone this repository
git clone https://github.com/Dvirus97/dotfiles.git ~/dotfiles

# 2. Run the installation script
chmod +x ~/dotfiles/install.sh && ~/dotfiles/install.sh
```

### Final Manual Steps After Installation
1. **GitHub Login:** Run `gh auth login` in the terminal to authenticate your GitHub account.
2. **Terminal Font:** Open your Terminal settings/preferences and set the font to **`JetBrainsMono Nerd Font`** (so icons render properly).
3. **Manual Apps:** Install **Antigravity** and **Antigravity IDE** manually if needed.
4. **Reload:** Restart the terminal or run `source ~/.zshrc`.

---

## Daily Usage (Updating Settings)

The installation script uses **Symlinks** (`~/.zshrc` points directly to `~/dotfiles/zshrc`). 
You can edit `~/.zshrc` or `~/.config/starship.toml` normally from anywhere.

To save and push your changes to GitHub from any directory, run:

```bash
dotpush "Optional commit message"
```

To pull updates onto another Mac:

```bash
cd ~/dotfiles && git pull
```
