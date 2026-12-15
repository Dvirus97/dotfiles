# [ -f "$ZSH_CUSTOM_DIR/helpers.zsh" ] && source "$ZSH_CUSTOM_DIR/helpers.zsh"
[ -f "${0:A:h}/helpers.zsh" ] && source "${0:A:h}/helpers.zsh" # {0:A:h} current folder

# --- Ollama Environment Variables ---
export OLLAMA_KEEP_ALIVE="60m"
export OLLAMA_CONTEXT_LENGTH="16384"

# --- Ollama Management & Helpers ---
_OLLAMA_MAIN_MODEL="qwen3.8:27b-mlx"

# Prompt to create commit message
_GCM_PROMPT="Write a single concise Conventional Commit message (e.g., feat: ..., fix: ..., refactor: ...) for this git changes. Return ONLY the commit message without quotes, backticks, or markdown."

_ollama_header() {
  print -P "\n%B%F{cyan}━━━ 🦙 $1 ━━━%f%b" >&2
}

# @doc List all Ollama models installed locally
alias ol="_ollama_header 'Installed Models (ollama list)' && ollama list"
# @doc Show Ollama models currently loaded in RAM/GPU
alias ops="_ollama_header 'Active in GPU/RAM (Process Status) (ollama ps)' && ollama ps"
# @doc Tail the live Ollama server log
alias olog="_ollama_header 'Live Server Logs (Ctrl+C to exit)' && tail -f ~/.ollama/logs/server.log"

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

# @doc [ollama show <model>] Inspect model architecture, parameters, and template
# @doc [ollama rm <model>] Delete a model from disk
# @doc [ollama list] List all installed models
# @doc [ollama pull <model>] Download a model from the Ollama Hub
# @doc [ollama push <model>] Upload a model to the Ollama Hub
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
