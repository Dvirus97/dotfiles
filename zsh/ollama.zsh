# [ -f "$ZSH_CUSTOM_DIR/helpers.zsh" ] && source "$ZSH_CUSTOM_DIR/helpers.zsh"
[ -f "${0:A:h}/helpers.zsh" ] && source "${0:A:h}/helpers.zsh" # {0:A:h} current folder

# --- Ollama Environment Variables ---
export OLLAMA_KEEP_ALIVE="60m"
export OLLAMA_CONTEXT_LENGTH="16384"

export OLLAMA_KV_CACHE_DISK_SIZE="15GiB"
export OLLAMA_KV_CACHE_DISK_TTL="12h"
if [[ "$OSTYPE" == "darwin"* ]]; then
  launchctl setenv OLLAMA_KV_CACHE_DISK_SIZE "15GiB"
  launchctl setenv OLLAMA_KV_CACHE_DISK_TTL "12h"
fi

# route Claude Code to local Ollama server
export ANTHROPIC_BASE_URL="http://localhost:11434"
export ANTHROPIC_AUTH_TOKEN="ollama"
export ANTHROPIC_MODEL="qwen4:35b-a3b-dflash2-nvfp4"

# --- Ollama Models Configuration ---
_OLLAMA_MAIN_MODEL="qwen4:35b-a3b-dflash2-nvfp4"

# Customizable list of favorite models for quick switching (oswitch)
# private for me to remember (not in use)
_OLLAMA_MODELS=(
  "qwen4:35b-a3b-dflash2-nvfp4"
  "qwen3.8:27b-mlx"
  "qwen3.5:9b"
  "qwen2.5-coder:7b"
  "qwen2.5-coder:1b"
  "gemma4:latest"
)

# Internal helper: verify the target model is installed locally before running
_ollama_ensure_model() {
  local target="${1:-$_OLLAMA_MAIN_MODEL}"
  if ! ollama list 2>/dev/null | awk 'NR>1 {print $1}' | grep -Fxq "$target"; then
    print -P "%F{red}❌ Model '$target' is not installed locally.%f" >&2
    print -P "%F{yellow}💡 Run 'oswitch' to select an available model or 'ollama pull $target'.%f" >&2
    return 1
  fi
}

# Prompt to create commit message
_GCM_PROMPT="Write a single concise Conventional Commit message (e.g., feat: ..., fix: ..., refactor: ...) for this git changes. Return ONLY the commit message without quotes, backticks, or markdown."

# Thin wrapper around the shared _header helper (helpers.zsh), with the llama emoji.
_ollama_header() {
  _header "🦙 $1" "cyan"
}

# @doc List all Ollama models installed locally
alias ol="_ollama_header 'Installed Models (ollama list)' && ollama list"
# @doc Show Ollama models currently loaded in RAM/GPU
alias ops="_ollama_header 'Active in GPU/RAM (Process Status) (ollama ps)' && ollama ps"
# @doc Tail the live Ollama server log
alias olog="_ollama_header 'Live Server Logs (Ctrl+C to exit)' && tail -f ~/.ollama/logs/server.log"
# @doc warm main model (owarm alias)
alias ow="owarm"

# @doc Unload all active Ollama models from RAM/GPU
ostop() {
  _ollama_header "Unloading Models from RAM"
  local models=("${(@f)$(ollama ps | awk 'NR>1 {print $1}')}")

  if [[ -z "${models[1]}" ]]; then
    print -P "%F{yellow}⚠️  No models are currently running in RAM.%f"
    return 0
  fi

#   echo "$models" | xargs -n 1 ollama stop
  for model in $models; do
    print -P "🛑 Stopping %B%F{magenta}$model%f%b..."
    ollama stop "$model"
  done

  print -P "%B%F{green}✅ All models unloaded successfully.%f%b\n"
}

# @doc Preload an Ollama model into RAM/GPU
owarm() {
  local model="${1:-$_OLLAMA_MAIN_MODEL}"
  _ollama_ensure_model "$model" || return 1

  _ollama_header "Warming up $model in GPU"
  _run_with_spinner "Loading model into RAM..." ollama run "$model" "" > /dev/null
  print -P "%B%F{green}🔥 $model is hot and ready in RAM!%f%b\n"
}


# @doc Show Ollama model disk usage and available SSD space
odisk() {
  _ollama_header "Disk Usage"
  print -P "📦 Ollama Models: %B%F{magenta}$(du -sh ~/.ollama/models | cut -f1)%f%b"
  print -P "💾 Mac SSD Free:   %B%F{green}$(df -h / | awk 'NR==2 {print $4}')%f%b\n"
}

# @doc [oask ""] Ask the local Ollama model a question with optional piped input
oask() {
  local piped_input=""
  
  # check if input is being piped into the function (e.g. git status | oask "...")
  if [[ ! -t 0 ]]; then
    piped_input=$(cat)
  fi

  # check if a question was provided as an argument or if input is being piped into the function
  if [[ -z "$1" && -z "$piped_input" ]]; then
    print -P "%F{yellow}Usage: oask <question>  OR  <command> | oask <question>%f"
    return 1
  fi

  _ollama_ensure_model "$_OLLAMA_MAIN_MODEL" || return 1

  # _ollama_header "Qwen 3.8 Quick Answer"
  _ollama_header "${_OLLAMA_MAIN_MODEL} Quick Answer"

  if [[ -n "$piped_input" ]]; then
    printf "%s\n\nQuestion: %s" "$piped_input" "$*" | _run_with_spinner "Thinking..." ollama run "$_OLLAMA_MAIN_MODEL" --hidethinking | glow -
  else
    _run_with_spinner "Thinking..." ollama run "$_OLLAMA_MAIN_MODEL" --hidethinking "$*" | glow -
  fi
}

# @doc Generate a Commit message from changes or status (gcm [-s | --status])
gcm() {
  local context
  if [[ "$1" == "-s" || "$1" == "--status" ]]; then
    context=$(git status -s)
  else
    context=$(git diff --staged)
  fi

  if [[ -z "$context" ]]; then
    print -P "%F{yellow}⚠️  No changes found to analyze. Run 'git add' first.%f"
    return 1
  fi

  _ollama_ensure_model "$_OLLAMA_MAIN_MODEL" || return 1

  _ollama_header "Generating Commit Message"
  local msg=$(echo "$context" | _run_with_spinner "Analyzing changes..." ollama run "$_OLLAMA_MAIN_MODEL" --hidethinking "$_GCM_PROMPT" | tr -d '\r')

  if [[ -z "$msg" ]]; then
    print -P "%F{red}❌ Failed to generate commit message.%f"
    return 1
  fi

  print -P "💡 Suggested: %B%F{green}$msg%f%b\n"

  local key
  read -k 1 "key?Commit with this message? [y/N] "
  echo ""

  if [[ "$key" == [yYט] ]]; then
    git commit -m "$msg"
  else
    print -P "%F{yellow}❌ Commit aborted.%f"
  fi
}

# @doc Display a cheatsheet of custom and built-in Ollama commands
alias ohelp='dothelp ollama.zsh'

# @doc Switch active main model (use '-p' or '--permanent' to save as default in file)
oswitch() {
  local permanent=false
  local target=""

  for arg in "$@"; do
    if [[ "$arg" == "-p" || "$arg" == "--permanent" ]]; then
      permanent=true
    else
      target="$arg"
    fi
  done

  local installed=("${(@f)$(ollama list 2>/dev/null | awk 'NR>1 {print $1}')}")

  if [[ -z "${installed[1]}" ]]; then
    print -P "%F{yellow}⚠️  No installed models found. Run 'ollama pull <model>' first.%f"
    return 1
  fi

  if [[ -z "$target" ]]; then
    target=$(printf "%s\n" "${installed[@]}" | fzf --prompt="🦙 Switch Model (Current: $_OLLAMA_MAIN_MODEL) > " --height=40% --reverse --border)
  else
    local found=""
    for m in "${installed[@]}"; do
      if [[ "$m" == *"$target"* ]]; then
        found="$m"
        break
      fi
    done

    if [[ -z "$found" ]]; then
      print -P "%F{red}❌ Model matching '$target' is not installed.%f"
      return 1
    fi
    target="$found"
  fi

  [[ -z "$target" ]] && return 0

  _OLLAMA_MAIN_MODEL="$target"
  print -P "🔄 Switched active model to: %B%F{green}$_OLLAMA_MAIN_MODEL%f%b"

  if [[ "$permanent" == true ]]; then
    local ollama_file="${DOTFILES_DIR:-$HOME/dotfiles}/zsh/ollama.zsh"
    if _set_config_var "$ollama_file" "_OLLAMA_MAIN_MODEL" "$_OLLAMA_MAIN_MODEL"; then
      print -P "💾 Saved %B%F{cyan}$_OLLAMA_MAIN_MODEL%f%b as permanent default in %Bollama.zsh%b"
    fi
  fi

  local key
  read -k 1 "key?Unload old models & warm up $_OLLAMA_MAIN_MODEL now? [y/N] "
  echo ""
  if [[ "$key" == [yYט] ]]; then
    ostop
    owarm "$_OLLAMA_MAIN_MODEL"
  fi
}



# @doc [ollama show <model>] Inspect model architecture, parameters, and template
# @doc [ollama run <model> [prompt]] Chat with a model in the terminal
# @doc [ollama stop <model>] Stop a running model
# @doc [ollama ps] List models currently loaded in memory
# @doc [ollama create <name> -f <Modelfile>] Create a model from a Modelfile
# @doc [ollama cp <source> <destination>] Copy a model
# @doc [ollama rm <model>] Delete a model from disk
# @doc [ollama list] List all installed models
# @doc [ollama pull <model>] Download a model from the Ollama Hub
# @doc [ollama push <model>] Upload a model to the Ollama Hub
# @doc [ollama serve] Start the Ollama server
# @doc [ollama signin] Sign in to Ollama
# @doc [ollama signout] Sign out of Ollama
# @doc [ollama whoami] Show the signed-in Ollama account
# @doc [ollama update <model>] Update a model to the latest version



#####################################################################

#- ollama list
#	- see all installed models
#
#- ollama ps 
#	- current running model
#
#- ollama show <model>
#	- ollama show qwen3.8:27b-mlx
#	- details on a specific model
#
#- ollama stop <model>
#	- free ram now. (instead of waiting for automatic cleaning)
#
#- ollama rm <model>
#	- delete model form disc
#
#- tail -f ~/.ollama/logs/server.log
#	- live view of ollama requests (debug)
#
#- df -h /
#	- Avail - free space on disc
#
#- du -sh ~/.ollama/models
#	- disc size of all ollama folder (all models)
