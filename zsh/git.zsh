# Git setup
# @doc [git --version] Show the installed Git version
# @doc [git init] Initialize a new Git repository
# @doc [git clone <url>] Clone a repository into a new directory
# @doc [git clone --depth 1 <url>] Clone only the latest commit history
# @doc [git config --global user.name "<name>"] Set the global Git author name
# @doc [git config --global user.email "<email>"] Set the global Git author email
# @doc [git config --global init.defaultBranch main] Set main as the default branch name
# @doc [git config --list --show-origin] Show Git configuration and where each value is set

# Repository status
# @doc [git status] Show the working tree status
# @doc [git status --short] Show a compact working tree status
# @doc [git log] Show commit history
# @doc [git log --oneline --graph --decorate --all] Show a visual history of all branches
# @doc [git log -n <count>] Show a limited number of recent commits
# @doc [git log --follow -- <file>] Show history for a file, including renames
# @doc [git diff] Show unstaged changes
# @doc [git diff --cached] Show staged changes
# @doc [git diff <branch-a>..<branch-b>] Compare two branches
# @doc [git diff <commit>] Compare the working tree with a commit
# @doc [git blame <file>] Show the commit responsible for each line in a file

# Staging and commits
# @doc [git add <file>] Stage a file
# @doc [git add .] Stage all changes in the current repository
# @doc [git add -p] Interactively choose changes to stage
# @doc [git reset <file>] Unstage a file while keeping its changes
# @doc [git restore <file>] Discard unstaged changes in a file
# @doc [git restore --staged <file>] Unstage a file while keeping it unchanged
# @doc [git commit -m "<message>"] Create a commit with a message
# @doc [git commit --amend] Edit the latest commit message or add newly staged changes
# @doc [git commit --amend --no-edit] Update the latest commit without changing its message

# Branches
# @doc [git branch] List local branches
# @doc [git branch -a] List local and remote branches
# @doc [git branch -r] List remote branches
# @doc [git branch <name>] Create a new branch without switching to it
# @doc [git switch <branch>] Switch to an existing branch
# @doc [git switch -c <branch>] Create and switch to a new branch
# @doc [git switch --detach <commit>] Check out a commit without attaching to a branch
# @doc [git branch -d <branch>] Delete a merged local branch
# @doc [git branch -D <branch>] Force-delete a local branch
# @doc [git branch -m <new-name>] Rename the current branch
# @doc [git branch --show-current] Print the current branch name

# Merge and rebase
# @doc [git merge <branch>] Merge a branch into the current branch
# @doc [git merge --no-ff <branch>] Merge a branch and always create a merge commit
# @doc [git merge --abort] Abort the current merge
# @doc [git rebase <branch>] Reapply current commits onto another branch
# @doc [git rebase -i <commit>] Interactively rewrite commits from a commit onward
# @doc [git rebase --continue] Continue rebase after resolving conflicts
# @doc [git rebase --abort] Abort the current rebase
# @doc [git cherry-pick <commit>] Apply a commit from another branch
# @doc [git cherry-pick --continue] Continue cherry-pick after resolving conflicts
# @doc [git cherry-pick --abort] Abort the current cherry-pick

# Remotes
# @doc [git remote -v] Show configured remote names and URLs
# @doc [git remote add <name> <url>] Add a remote repository
# @doc [git remote remove <name>] Remove a remote
# @doc [git remote rename <old> <new>] Rename a remote
# @doc [git remote set-url <name> <url>] Change a remote URL
# @doc [git fetch] Download remote commits and refs without merging
# @doc [git fetch --all --prune] Fetch all remotes and remove stale remote-tracking refs
# @doc [git pull] Fetch and integrate the tracked remote branch
# @doc [git pull --rebase] Fetch and rebase local commits onto the remote branch
# @doc [git push] Push the current branch to its upstream remote
# @doc [git push -u origin <branch>] Push a branch and set it as the upstream
# @doc [git push origin --delete <branch>] Delete a remote branch

# Stash
# @doc [git stash] Stash tracked working tree changes
# @doc [git stash push -u -m "<message>"] Stash tracked and untracked changes with a message
# @doc [git stash list] List saved stashes
# @doc [git stash show -p <stash>] Show the changes in a stash
# @doc [git stash pop] Apply and remove the latest stash
# @doc [git stash apply <stash>] Apply a stash without removing it
# @doc [git stash drop <stash>] Delete a stash
# @doc [git stash clear] Delete all stashes

# Undo and recovery
# @doc [git revert <commit>] Create a commit that reverses a commit
# @doc [git reset --soft <commit>] Move HEAD to a commit and keep staged and working changes
# @doc [git reset --mixed <commit>] Move HEAD to a commit and keep working changes unstaged
# @doc [git reset --hard <commit>] Move HEAD and discard working tree changes
# @doc [git reflog] Show recent HEAD movements and recovery references
# @doc [git clean -n] Preview untracked files and directories that would be removed
# @doc [git clean -fd] Remove untracked files and directories

# Tags
# @doc [git tag] List tags
# @doc [git tag <tag>] Create a lightweight tag at the current commit
# @doc [git tag -a <tag> -m "<message>"] Create an annotated tag
# @doc [git tag -d <tag>] Delete a local tag
# @doc [git push origin <tag>] Push a tag to a remote
# @doc [git push origin --delete <tag>] Delete a remote tag

# Submodules
# @doc [git submodule add <url> <path>] Add a submodule
# @doc [git submodule update --init --recursive] Initialize and update submodules
# @doc [git submodule status] Show submodule revisions and status

# Worktrees
# @doc [git worktree add <path> <branch>] Add a linked worktree for a branch
# @doc [git worktree add -b <branch> <path>] Create a branch and linked worktree
# @doc [git worktree list] List linked worktrees
# @doc [git worktree remove <path>] Remove a linked worktree
# @doc [git worktree prune] Remove stale worktree metadata

# @doc Show help for a git command
alias githelp='dothelp git.zsh'

# @doc show git diff in vscode as file
alias gdiff='git diff | code -'
