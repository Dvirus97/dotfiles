#################################
# =====  Explain Terminal =====
#################################

# bat(cat) flags:
# -p = print without paging, -n = line numbers, -A = non-printable chars, -P = header, -H = syntax highlight

# show path content in terminal:
# @doc [echo $PATH | tr ':' '\n'] Print the content of PATH object

#   # add folders to path
#   # echo = print , >> = add to file (no override), '' = create str not command 
#   # : = separator between values in $PATH
#   # $HOME = /Users/dvirus
#   # $PATH = current (old) PATH value
#   # export = available also from terminal
# echo 'export PATH="$HOME/my-tools:$PATH"' >> ~/.zshrc

# redirect error to /dev/null (ignore it):
# 2 = error, > = redirect, /dev/null = ignore
# <command> 2>/dev/null || <alternative command>

# Zsh Test Operators:
#• [ ] - this is a short IF statement.
#• && - this is a short AND statement. 
# [ -f path ] = regular file | [ -L path ] = symlink | [ -e path ] = exists
# [ -z str ]  = empty string | [ -d path ] = directory | [ -s path ] = non-empty | [ -x path ] = executable

# source can only read files, so we use process substitution to run the command and replace the <(command) with the output of the command like a temp file.
# <(command) - Process Substitution. it runs the command and replaces the <(command) with the output of the command.

# (...) - run code in a subShell. so all cd and staff are temporary.

# mkdir -p = -p (parent) = create parent directories if they don't exist. if mkdir -p a/b/c it create all tree folders.
#  mkdir -p "$(dirname "$dest")"  -  $(dirname "$route") = get the directory name of the route. (ex: /a/b/c/file.txt -> /a/b/c)

# chmod +x <file> = give execute permission to the file.
# chmod = change mode (permissions) of the file.
# +x = add execute permission.
# -x = remove execute permission.

# @doc [pwd] (cwd) print working directory 
# cd = change directory
# ls = list directory contents
# cp = copy files
# mkdir = make directory
# @doc [touch ""] create empty file
# cat = concatenate files and print on the standard output
# less = display file contents one page at a time
# grep = search text or search file for lines that match a regular expression
# sed = stream editor for filtering and transforming text
# awk = pattern scanning and processing language
# find = search for files in a directory hierarchy
# xargs = build and execute command lines from standard input
# sort = sort lines of text files
# uniq = report or omit repeated lines
# head = output the first part of files
# tail = output the last part of files
# tar = archive utility
# gzip = compress files
# gunzip = decompress files
# zip = compress files
# unzip = decompress files
# ssh = remote login or command execution
# mv = move files
# rm = remove files

# Parameter Expansion:
# "${var#pattern}"  = Remove shortest match from start
# "${var##pattern}" = Remove longest match from start
# "${var%pattern}"  = Remove shortest match from end
# "${var%%pattern}" = Remove longest match from end

# export all dotfiles folder into one text file (dotexport).
# (cd ~/dotfiles && find . -maxdepth 4 -not -path '*/.*' -type f | sort | while read -r f; do echo "=== FILE: $f ==="; cat "$f"; echo ""; done) > ~/Desktop/dotfiles-all.txt
