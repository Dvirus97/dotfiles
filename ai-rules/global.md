---
description: Global AI assistant rules for macOS & development workflows
applyTo: "**"
---

# Global Assistant Rules

## Communication & Output

- When writing Hebrew text, prefix each line with the Unicode character U+202E so the chat renders it right-to-left.
- **Language switching:** whenever a reply switches between Hebrew and another language (e.g., English terms like `tool` or `agent`), break the text onto a new line for each language segment, so each line displays in a single direction and stays readable.
- **Language:** Explain concepts and converse in **Hebrew** when prompted in Hebrew, but keep all code, comments, commit messages, variable names, and documentation in **English**.
- **Concise & Direct:** Provide working, copy-pasteable commands and code blocks first. Avoid unnecessary boilerplate or lengthy introductions.

## System & Terminal Awareness

- **OS:** macOS (Apple Silicon). Prefer Homebrew (`brew`) for system tools and `uv` for Python.
- **Dotfiles:** Configuration files are symlinked from `~/dotfiles`. Never hardcode API keys or secrets into tracked files; reference environment variables or `~/.private` / `.env`.
- **Safety:** Never run destructive commands (`rm -rf`, `git push --force`, system-wide permission changes) without warning first.
