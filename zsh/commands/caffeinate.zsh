# caffeinate cheat sheet
# @doc [caffeinate] Prevent the system from idle sleeping until you press Ctrl+C
# @doc [caffeinate -d] Prevent the display from sleeping as well
# @doc [caffeinate -i] Prevent the system from idle sleeping (default assertion)
# @doc [caffeinate -m] Prevent the disk from idle sleeping
# @doc [caffeinate -s] Prevent the system from sleeping while on AC power
# @doc [caffeinate -u] Declare the user active (turns the display on, 5s default)
# @doc [caffeinate -t 3600] Keep the system awake for 1 hour (seconds), then release
# @doc [caffeinate -t 3600 -d] Keep display and system awake for 1 hour
# @doc [caffeinate -w <pid>] Keep the system awake until the process with that PID exits
# @doc [caffeinate -i make] Run a command and prevent idle sleep only while it runs
# @doc [caffeinate -i ./long-job.sh] Wrap a script so the Mac stays awake during it
# @doc [pmset -g assertions] List current sleep assertions and who is holding them
# @doc [pmset -g] Show the current power management settings