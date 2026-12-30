#!/usr/bin/env python3
"""
Toggle the AI-shortcuts block in a keybindings.json between Claude Code and Copilot.

The file is expected to contain two marker-delimited blocks:

    // ----- CLAUDE CODE (active) -----
    ... bindings ...

    // ----- COPILOT (legacy) -----
    ... bindings ...

Whichever block has uncommented `{ ... }` lines is the live one. This script
flips the state: the live block gets commented out and the dormant block gets
uncommented.
"""

from __future__ import annotations

import sys
from pathlib import Path

CLAUDE = "// ----- CLAUDE CODE (active) -----"
COPILOT = "// ----- COPILOT (legacy) -----"

# Expected number of CLI arguments: the keybindings.json path.
EXPECTED_ARGS = 2


def end_of_block(lines: list[str], start: int) -> int:
    """End of the block: the next blank line, or the line that opens the next block."""
    for i in range(start + 1, len(lines)):
        if not lines[i].strip():
            return i
        if CLAUDE in lines[i] or COPILOT in lines[i]:
            return i
    return len(lines)


def set_commented(lines: list[str], start: int, end: int, *, commented: bool) -> None:
    """Add or strip the `// ` prefix on every binding line in [start, end)."""
    i = start
    while i < end:
        line = lines[i]
        stripped = line.lstrip()

        # Skip blank lines and section markers
        if not stripped or stripped.startswith("// -----"):
            i += 1
            continue

        # Found a binding object start
        if stripped.startswith(("{", "// {")):
            # Find the closing brace
            j = i
            brace_count = 0
            while j < len(lines):
                current = lines[j]
                if "{" in current:
                    brace_count += current.count("{")
                if "}" in current:
                    brace_count -= current.count("}")
                if brace_count <= 0:
                    break
                j += 1

            # Comment/uncomment all lines in this binding
            for k in range(i, j + 1):
                line_content = lines[k].lstrip()
                if commented and not line_content.startswith("//"):
                    lines[k] = "    // " + line_content
                elif not commented and line_content.startswith("// "):
                    # Remove "// " and restore original indentation
                    lines[k] = "    " + line_content.replace("// ", "", 1)

            i = j + 1
        else:
            i += 1


def main() -> int:
    if len(sys.argv) != EXPECTED_ARGS:
        sys.exit("Usage: toggle.py <keybindings.json>")

    path = Path(sys.argv[1])
    if not path.is_file():
        sys.exit(f"Error: '{path}' not found.")

    lines = path.read_text(encoding="utf-8").split("\n")

    try:
        claude_at = next(i for i, line in enumerate(lines) if CLAUDE in line)
        copilot_at = next(i for i, line in enumerate(lines) if COPILOT in line)
    except StopIteration:
        sys.exit("Error: block markers not found — is the file in the expected shape?")

    claude_end = end_of_block(lines, claude_at)
    copilot_end = end_of_block(lines, copilot_at)

    # Whichever block is currently live is the one whose bindings are uncommented.
    claude_live = any(
        lines[i].lstrip().startswith("{") for i in range(claude_at, claude_end)
    )
    copilot_live = any(
        lines[i].lstrip().startswith("{") for i in range(copilot_at, copilot_end)
    )

    if claude_live == copilot_live:
        sys.exit(
            "Error: both blocks are in the same state — fix the file by hand first."
        )

    # Flip: the outgoing block gets commented, the incoming one uncommented.
    if claude_live:
        set_commented(lines, claude_at, claude_end, commented=True)
        set_commented(lines, copilot_at, copilot_end, commented=False)
        print("AI shortcuts are now: Copilot")
    else:
        set_commented(lines, claude_at, claude_end, commented=False)
        set_commented(lines, copilot_at, copilot_end, commented=True)
        print("AI shortcuts are now: Claude Code")

    path.write_text("\n".join(lines), encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
