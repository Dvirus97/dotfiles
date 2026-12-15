# 1. Pure UI function: spins as long as the given PID is alive
_spinner() {
  local pid=$1
  local msg="${2:-Loading...}"
  local spin='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
  local i=0 start_time=$SECONDS

  tput civis 2>/dev/null >&2

  while kill -0 "$pid" 2>/dev/null; do
    i=$(( (i + 1) % ${#spin} ))
    printf "\r\033[36m%s\033[0m %s \033[90m(%ds)\033[0m" "${spin:$i:1}" "$msg" "$(( SECONDS - start_time ))" >&2
    sleep 0.1
  done

  printf "\r\033[K" >&2
  tput cnorm 2>/dev/null >&2
}

# 2. Execution wrapper: runs any command in background, shows _spinner, and prints clean output
_run_with_spinner() {
  setopt local_options no_monitor
  local spin_msg="$1"
  shift

  local tmp_file=$(mktemp)
  "$@" > "$tmp_file" 2>/dev/null &
  local pid=$!

  trap 'kill $pid 2>/dev/null; printf "\r\033[K" >&2; tput cnorm 2>/dev/null >&2; rm -f "$tmp_file"; return 130' INT TERM

  _spinner "$pid" "$spin_msg"

  wait "$pid"
  local exit_code=$?
  trap - INT TERM

  if [[ $exit_code -eq 0 && -s "$tmp_file" ]]; then
    cat "$tmp_file"
  fi
  rm -f "$tmp_file"
  return $exit_code
}
