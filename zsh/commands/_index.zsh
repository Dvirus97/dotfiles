# _index.zsh — single entry point for zsh/commands/
#
# Sources every *.zsh cheat sheet in this directory so ~/.zshrc only needs
# one line. Each file only defines aliases and @doc comments, so re-sourcing
# them on shell reload is safe.

_commands_dir="${0:A:h}"
for _commands_file in "$_commands_dir"/*.zsh(N); do
  # Skip this file so it doesn't re-source itself
  [[ "$_commands_file" == "$_commands_dir/_index.zsh" ]] && continue
  source "$_commands_file"
done
unset _commands_dir _commands_file