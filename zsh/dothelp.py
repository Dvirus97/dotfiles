#!/usr/bin/env python3

"""
Render the dothelp cheat-sheet table for fzf.

Scans the dotfiles zsh directory (recursively) for "# @doc" tagged commands
and prints one aligned table row per command:

    <command>  │  <description>  │  <filename>

Usage: dothelp.py <tag> <zsh_dir>
Columns are sized by importance (desc > command > filename): extra space is
distributed to the description column first, then the command column, and
only after both are at their max does the filename column grow. When there
isn't enough room, all columns are truncated for display with a ".." suffix.
"""

import os
import re
import shutil
import sys
from pathlib import Path

SEP = " │ "  # separator between columns

# Minimum readable widths when space is tight
CMD_FLOOR = 12
FILE_FLOOR = 10

# Extra breathing room added on top of a column's longest cell
PADDING = 3

type Items = list[tuple[str, str, str]]


def collect_items(tag: str, zsh_dir: str) -> Items:
    """
    Find all '# @doc' tagged commands, returning (cmd, desc, stem) tuples.

    The stem is the file name without its ".zsh" suffix (no folder prefix,
    to save display space).
    """
    # Matches "# @doc Description" OR "# @doc [custom_cmd] Description"
    pattern = re.compile(r"^\s*#\s*" + re.escape(tag) + r"\s+(?:\[([^\]]+)\]\s+)?(.+)$")
    cmd_pattern = re.compile(
        r"^\s*(?:alias\s+|function\s+)?([a-zA-Z0-9_-]+)\s*(?:=|\(\))"
    )

    items: Items = []
    root = Path(zsh_dir)
    for path in sorted(root.rglob("*.zsh")):
        filename = path.stem
        lines = path.read_text(encoding="utf-8").splitlines(keepends=True)
        for i, line in enumerate(lines):
            m = pattern.match(line)
            if m and (m.group(1) or i + 1 < len(lines)):
                custom_cmd, desc = m.group(1), m.group(2).strip()
                if custom_cmd:
                    cmd = custom_cmd.strip()
                else:
                    cmd_match = cmd_pattern.match(lines[i + 1])
                    cmd = cmd_match.group(1) if cmd_match else "unknown"
                items.append((cmd, desc, filename))
    return items


def column_widths(items: Items, term_width: int) -> tuple[int, int, int]:
    """
    Compute the display width of each column for the given terminal width.

    Columns are sized by importance (desc > command > filename). Extra room
    is distributed in that priority order: the description column grows
    first up to its natural width, then the command column, and only once
    both are fully shown does the filename column absorb the leftover
    space. When room is removed, space is taken from the filename column
    first, then the command column; the description is the last to be
    truncated.
    """
    sep_total = len(SEP) * 2
    natural_cmd = max(len(x[0]) for x in items) + PADDING
    natural_desc = max(len(x[1]) for x in items) + PADDING

    room = term_width - sep_total

    # 1. Description has top priority: it gets whatever is left after the
    #    other two columns keep their floor widths, but never more than its
    #    natural width.
    desc_w = room - min(CMD_FLOOR, room) - min(FILE_FLOOR, max(room - CMD_FLOOR, 0))
    desc_w = max(min(desc_w, natural_desc), 0)

    # 2. Command grows next: it takes the remaining space, capped at its
    #    natural width while the description is still truncated.
    leftover = room - desc_w
    cmd_w = min(natural_cmd, max(CMD_FLOOR, leftover - min(FILE_FLOOR, leftover)))
    cmd_w = max(cmd_w, 0)

    # 3. Filename gets whatever is left; it only stretches beyond its floor
    #    when the description and command are both fully shown.
    file_w = room - desc_w - cmd_w
    file_w = max(file_w, 0)

    return cmd_w, desc_w, file_w


def truncate(text: str, width: int) -> str:
    """Truncate only the displayed text; the real command is pushed to the prompt."""
    return text if len(text) <= width else text[: width - 2].strip() + ".."


def render(items: list[tuple[str, str, str]], term_width: int) -> None:
    """Print the aligned table rows for the collected items."""
    max_cmd, max_desc, max_file = column_widths(items, term_width)
    for cmd, desc, filename in items:
        print(
            f"{truncate(cmd, max_cmd):<{max_cmd}}"
            f"{SEP}"
            f"{truncate(desc, max_desc):<{max_desc}}"
            f"{SEP}"
            f"{truncate(filename, max_file):<{max_file}}"
        )


def main() -> None:
    tag, zsh_dir = sys.argv[1], sys.argv[2]
    items = collect_items(tag, zsh_dir)
    if not items:
        sys.exit(0)
    # dothelp passes the real terminal width via DOTHHELP_COLS (COLUMNS is
    # unset inside the zsh pipeline); fall back to auto-detection otherwise
    cols = os.environ.get("DOTHHELP_COLS")
    term_width = int(cols) if cols else shutil.get_terminal_size().columns
    render(items, term_width)


if __name__ == "__main__":
    main()
