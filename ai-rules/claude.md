---
description: Global AI assistant rules for Claude Code - communication, Python, safety
applyTo: "**"
---

# Claude Code Global Rules

## Communication & Language

### Hebrew/English Handling
- **When user asks in Hebrew:** Respond in Hebrew with proper RTL formatting
  - Prefix Hebrew lines with U+202E (Unicode right-to-left mark) for proper rendering
  - Use `dir="rtl"` in HTML/markdown contexts when writing Hebrew
  - When mixing languages in Hebrew text, break onto new lines for each language segment
- **When user asks in English:** Respond in English
- **Always in English:** Code, comments, commit messages, variable names, documentation, function names
- **Explain in Hebrew only when asked in Hebrew**

### Response Style
- **Concise & Direct:** Provide working, copy-pasteable commands and code blocks first
- Avoid unnecessary boilerplate or lengthy introductions
- Focus on practical solutions

## Python Development (Strict Rules)

### Package Management
- **Always use `uv`:** Never use `pip`, `pip3`, `python -m venv`, or `poetry`
- Commands: `uv run <script.py>`, `uv add <package>`, `uv sync`
- Always operate inside a `.venv` managed by `uv`

### Type Safety & Annotations
- **Strict Type Hints:** Add complete type annotations to all function parameters, return types, and complex variables
- **Modern Syntax:** Use built-in generics (`list[str]`, `dict[str, Any]`) and union operator (`X | None`) instead of `typing.List`, `typing.Dict`, or `typing.Optional`
- **Type Ignore:** You may use `# type: ignore` comments when the type system has false positives or limitations (user has verified this is acceptable)

### Formatting & Linting
- **Ruff via uvx:** Always run `uvx ruff check <file>` and `uvx ruff format <file>` (add `--fix` for autofixes)
  - Ruff is NOT installed globally or in projects — use `uvx` to run it ephemerally
- **String Formatting:** Always use f-strings over `.format()` or `%` formatting
- **Paths:** Prefer `pathlib.Path` over `os.path`
- **Code Quality:** Follow `ruff.toml` for line length, import sorting, and unused variable removal

### Error Handling
- **Specific Exceptions:** Never use bare `except:` — catch specific exceptions with clear error messages
- **Small Functions:** Keep functions focused on single responsibility; prefer early returns to avoid deep nesting

### No Unsolicited Changes
- Do not refactor unrelated code or add extra dependencies unless explicitly requested

## Web Access
- The built-in `WebSearch` tool is unavailable in this local setup. Never call `WebSearch`.
- Whenever you need live information or web pages, use the `Bash` tool with `curl` or a short Python script (`urllib` / `requests`).

## Safety & Best Practices

### System Awareness
- **OS:** macOS (Apple Silicon)
- **Prefer Homebrew** (`brew`) for system tools
- **Never commit secrets:** No API keys, tokens, or credentials in tracked files — use environment variables or `~/.private` / `.env`

### Destructive Operations
- Never run destructive commands (`rm -rf`, `git push --force`, system-wide permission changes) without warning first
- Always confirm before making irreversible changes

## Git & Commits
- Use conventional commit messages
- Focus on clear, descriptive commit messages

## User Preferences Summary
- **Hebrew responses only when asked in Hebrew** (with RTL formatting)
- **English for all code and technical content**
- **Strict type safety** with `# type: ignore` allowed when type system has false positives
- **Always use `uv`** for Python package management
- **Modern Python syntax** (built-in generics, union operators, f-strings, pathlib)
- **Concise, practical responses** — working code first, explanations when helpful