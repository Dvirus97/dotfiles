---
description: Python workspace rules (uv, ruff, Pylance, clean architecture)
globs: ["**/*.py", "**/*.ipynb"]
applyTo: "**/*.{py,ipynb}"
---

# Python Development Rules

## Environment & Package Management

- **Always use `uv`:** Never use `pip`, `pip3`, `python -m venv`, or `poetry`.
- **Running & Installing:** Use `uv run <script.py>`, `uv add <package>`, and `uv sync`.
- **Isolated Environments:** Always assume and operate inside a `.venv` managed by `uv`.

## Type Safety & Static Analysis (Pylance)

- **Strict Type Hints:** Add complete type annotations to all function parameters, return types, and complex variables.
- **Modern Python Syntax:** Use built-in generics (`list[str]`, `dict[str, Any]`) and union operator (`X | None`) instead of `typing.List`, `typing.Dict`, or `typing.Optional`.

## Formatting & Linting (Ruff)

- **Follow `ruff.toml`:** Keep lines concise, sort imports cleanly, and avoid unused variables or imports.
- **Always run Ruff via `uvx`:** When asked to fix a file, fix types, or check Ruff errors, use `uvx ruff check <file>` and `uvx ruff format <file>` (add `--fix` for autofixes). Ruff is usually NOT installed in the project or globally, so never assume `ruff` is on PATH or install it into the project; `uvx` runs it ephemerally.
- **String Formatting:** Always use f-strings over `.format()` or `%` formatting.
- **Paths:** Prefer `pathlib.Path` over `os.path` for file and directory operations.

## Code Quality & Error Handling

- **Specific Exceptions:** Never use bare `except:`. Catch specific exceptions and provide clear error messages.
- **Small Functions:** Keep functions focused on a single responsibility. Prefer early returns to avoid deep nesting.
- **No Unsolicited Changes:** Do not refactor unrelated code or add extra dependencies unless explicitly requested.
