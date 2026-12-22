# typst commands
# @doc [typst init <template>] Initialize a new project from a template
# @doc [typst compile <file.typ>] Compile a Typst file to PDF (output format inferred from extension)
# @doc [typst c <file.typ>] Compile a Typst file (alias for compile)
# @doc [typst compile <file.typ> out.html] Compile to a specific format (pdf/png/svg/html/bundle)
# @doc [typst compile -f html <file.typ>] Force the output format explicitly
# @doc [typst compile page-{0p}.png <file.typ>] Render each page as PNG (page number template required)
# @doc [typst compile --root <dir> <file.typ>] Set the project root for absolute paths
# @doc [typst compile --font-path <dir> <file.typ>] Add extra directories to search for fonts
# @doc [typst compile --input key=value <file.typ>] Pass a key-value pair visible via sys.inputs
# @doc [typst watch <file.typ>] Watch a file and recompile automatically on changes
# @doc [typst w <file.typ>] Watch a file and recompile (alias for watch)
# @doc [typst eval '1 + 1'] Evaluate a snippet of Typst code
# @doc [typst fonts] List all discovered fonts in system and custom font paths
# @doc [typst info] Show debugging information about the Typst installation
# @doc [typst completions <shell>] Generate shell completion scripts (zsh/bash/fish/elvish/powershell)
# @doc [typst --version] Print the installed Typst version
# @doc [typst help <command>] Show help for a Typst command

# @doc Show help for a Typst command
alias typsthelp='dothelp typst.zsh'
