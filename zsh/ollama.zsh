# --- Ollama Environment Variables ---
export OLLAMA_KEEP_ALIVE="60m"
export OLLAMA_CONTEXT_LENGTH="16384"

# --- Ollama Management & Helpers ---
_OLLAMA_MAIN_MODEL="qwen3.8:27b-mlx"

# prompt to create commit message
_GCM_PROMPT="Write a single concise Conventional Commit message (e.g., feat: ..., fix: ..., refactor: ...) for this git changes. Return ONLY the commit message without quotes, backticks, or markdown."

_ollama_header() {
  print -P "\n%B%F{cyan}━━━ 🦙 $1 ━━━%f%b"
}

alias ol="_ollama_header 'Installed Models (ollama list)' && ollama list"
alias ops="_ollama_header 'Active in GPU/RAM (Process Status) (ollama ps)' && ollama ps"
alias olog="_ollama_header 'Live Server Logs (Ctrl+C to exit)' && tail -f ~/.ollama/logs/server.log"

# Stop all active models in RAM/GPU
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

# load the model to the RAM before using it
owarm() {
  local model="${1:-$_OLLAMA_MAIN_MODEL}"
  _ollama_header "Warming up $model in GPU"
  ollama run "$model" "" > /dev/null
  print -P "%B%F{green}🔥 $model is hot and ready in RAM!%f%b\n"
}

# show disk usage of models and free space on SSD
odisk() {
  _ollama_header "Disk Usage"
  print -P "📦 Ollama Models: %B%F{magenta}$(du -sh ~/.ollama/models | cut -f1)%f%b"
  print -P "💾 Mac SSD Free:   %B%F{green}$(df -h / | awk 'NR==2 {print $4}')%f%b\n"
}

# Quick question to the local model (supports both direct text and piped input!)
oask() {
  local piped_input=""
  
  # check if input is being piped into the function (e.g. git status | oask "...")
  if [[ ! -t 0 ]]; then
    piped_input=$(cat)
  fi

  if [[ -z "$1" && -z "$piped_input" ]]; then
    print -P "%F{yellow}Usage: oask <question>  OR  <command> | oask <question>%f"
    return 1
  fi

  _ollama_header "Qwen 3.8 Quick Answer"

  if [[ -n "$piped_input" ]]; then
    # combine the command output with my question
    printf "%s\n\nQuestion: %s" "$piped_input" "$*" | ollama run "$_OLLAMA_MAIN_MODEL" --hidethinking
  else
    ollama run "$_OLLAMA_MAIN_MODEL" --hidethinking "$*"
  fi
}

# Generate a Git Commit Message (default: staged diff | use 'gcm -s' for git status)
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
  local msg=$(echo "$context" | ollama run "$_OLLAMA_MAIN_MODEL" --hidethinking "$_GCM_PROMPT")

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
