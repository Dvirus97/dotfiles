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

  # If stdin is a terminal (no piped input), redirect from /dev/null so background job won't hang
  if [[ -t 0 ]]; then
    "$@" < /dev/null > "$tmp_file" 2>/dev/null &
  else
    "$@" > "$tmp_file" 2>/dev/null &
  fi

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

# 3. Config file helper: safely updates a KEY="value" line inside any file
_set_config_var() {
  local file="$1"
  local key="$2"
  local value="$3"

  if [[ ! -f "$file" ]]; then
    print -P "%F{red}❌ Config file not found: $file%f" >&2
    return 1
  fi

  python3 -c '
import re, sys

path, key, new_val = sys.argv[1], sys.argv[2], sys.argv[3]
with open(path, "r", encoding="utf-8") as f:
    content = f.read()

pattern = re.compile(r"^(" + re.escape(key) + r"=).*$", flags=re.M)
updated, count = pattern.subn(lambda m: f"{m.group(1)}\"{new_val}\"", content, count=1)

if count == 0:
    sys.exit(1)

with open(path, "w", encoding="utf-8") as f:
    f.write(updated)
' "$file" "$key" "$value"
}


_header() {
  local content="$1"
  local color="${2:-cyan}"
  print -P "\n%B%F{$color}━━━ $content ━━━%f%b" >&2
}
