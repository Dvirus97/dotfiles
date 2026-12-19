# uv commands
# @doc [uv init] Create a new Python project with pyproject.toml
# @doc [uv init --bare] Create minimum Python project (only pyproject.toml)
# @doc [uv init --lib] Create a new Python library project
# @doc [uv init --script <file.py>] Create a standalone script with inline metadata
# @doc [uv add <package>] Add a dependency to the project and update the lockfile
# @doc [uv add --dev <package>] Add a development dependency to the project
# @doc [uv add --script <file.py> <package>] Add a dependency to a standalone script
# @doc [uv add -r requirements.txt] Add dependencies from a requirements.txt file
# @doc [uv remove <package>] Remove a dependency from the project
# @doc [uv sync] Install dependencies and update the project environment
# @doc [uv sync --frozen] Sync the environment without updating the lockfile
# @doc [uv lock] Resolve dependencies and update uv.lock
# @doc [uv lock --upgrade] Upgrade all dependencies in the lockfile
# @doc [uv lock --upgrade-package <package>] Upgrade a single dependency in the lockfile
# @doc [uv export] Export the lockfile to requirements.txt format
# @doc [uv tree] Display the project's dependency tree
# @doc [uv run <command>] Run a command inside the project environment
# @doc [uv run <file.py>] Run a Python script in the project environment
# @doc [uv run --with <package> <command>] Run a command with an extra temporary dependency
# @doc [uv run --script <file.py>] Run a standalone script with its inline dependencies
# @doc [uv venv] Create a virtual environment in .venv
# @doc [uv venv --python 3.12] Create a virtual environment with a specific Python version
# @doc [uv python install <version>] Install a managed Python version
# @doc [uv python list] List available and installed Python versions
# @doc [uv python pin <version>] Pin the project to a specific Python version
# @doc [uv python uninstall <version>] Uninstall a managed Python version
# @doc [uv pip install <package>] Install a package into the active environment (pip-compatible)
# @doc [uv pip install -r requirements.txt] Install packages from a requirements file
# @doc [uv pip uninstall <package>] Uninstall a package from the active environment
# @doc [uv pip list] List installed packages in the active environment
# @doc [uv pip freeze] Output installed packages in requirements format
# @doc [uv pip compile requirements.in] Compile requirements.in into a locked requirements.txt
# @doc [uv pip sync requirements.txt] Sync the environment exactly to a requirements file
# @doc [uv tool install <package>] Install a CLI tool globally in an isolated environment
# @doc [uv tool run <tool>] Run a CLI tool without installing it (alias: uvx)
# @doc [uvx <tool>] Run a CLI tool without installing it (shortcut for uv tool run)
# @doc [uv tool list] List installed uv tools
# @doc [uv tool upgrade <tool>] Upgrade an installed uv tool
# @doc [uv tool uninstall <tool>] Uninstall a uv tool
# @doc [uv build] Build the project into source distributions and wheels
# @doc [uv publish] Upload built distributions to a package index
# @doc [uv version] Show the project's version
# @doc [uv version --bump patch] Bump the project version (patch/minor/major)
# @doc [uv format] Format Python code in the project
# @doc [uv check] Run checks on the project
# @doc [uv audit] Audit the project's dependencies for vulnerabilities
# @doc [uv cache clean] Clear the uv cache
# @doc [uv cache prune] Remove unused cache entries
# @doc [uv cache size] Show the size of the uv cache
# @doc [uv self update] Update the uv executable to the latest version
# @doc [uv workspace] Inspect uv workspaces
# @doc [uv auth] Manage authentication for package indexes

# python / pip commands (classic, non-uv)
# @doc [python3 -m venv .venv] Create a virtual environment in .venv
# @doc [source .venv/bin/activate] Mac/Linux Activate the virtual environment
# @doc [venv\Scripts\activate] Windows Activate the virtual environment
# @doc [deactivate] Exit the virtual environment
# @doc [python3 <file.py>] Run a Python script
# @doc [python3 -m pip install <package>] Install a package into the active environment
# @doc [python3 -m pip install -r requirements.txt] Install packages from a requirements file
# @doc [python3 -m pip freeze > requirements.txt] Save installed packages to requirements.txt
# @doc [python3 -m pip list] List installed packages in the active environment
# @doc [python3 -m pip uninstall <package>] Uninstall a package from the active environment
# @doc [python3 -m pip install --upgrade pip] Upgrade pip itself

# @doc Show help for a UV command
alias uvhelp='dothelp uv.zsh'
