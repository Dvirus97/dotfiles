#!/bin/zsh
# Smoke test: syntax-check all zsh files and compile dothelp.py.
# Run manually via `smoke` or automatically by the git pre-commit hook.
set -u

DOTFILES_ROOT="${DOTFILES_DIR:-$HOME/dotfiles}"
errors=0

echo "🔍 Smoke test: $DOTFILES_ROOT"

# 1. zsh syntax check (no execution)
for f in "$DOTFILES_ROOT/zshrc" "$DOTFILES_ROOT"/zsh/*.zsh "$DOTFILES_ROOT"/zsh/commands/*.zsh "$DOTFILES_ROOT"/scripts/*.sh; do
  [ -f "$f" ] || continue
  if output=$(zsh -n "$f" 2>&1); then
    echo "  ✅ ${f#$DOTFILES_ROOT/}"
  else
    echo "  ❌ ${f#$DOTFILES_ROOT/}"
    echo "$output" | sed 's/^/     /'
    errors=$((errors + 1))
  fi
done

# 2. Byte-compile dothelp.py
if command -v python3 >/dev/null; then
  if python3 -I -m py_compile "$DOTFILES_ROOT/zsh/dothelp.py" 2>/dev/null; then
    echo "  ✅ zsh/dothelp.py"
  else
    echo "  ❌ zsh/dothelp.py"
    python3 -I -m py_compile "$DOTFILES_ROOT/zsh/dothelp.py"
    errors=$((errors + 1))
  fi
fi

if (( errors > 0 )); then
  echo "💥 $errors file(s) failed the syntax check"
  exit 1
fi
echo "✅ All good"
