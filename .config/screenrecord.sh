#!/usr/bin/env bash
#
# screenrecord.sh - Toggle screen recording for a selected region on Wayland.
#
# Workflow:
#   1. First invocation: Prompt for area selection via slurp and begin recording.
#   2. Second invocation: Gracefully terminate recording and save video.

STATE_DIR="${XDG_RUNTIME_DIR:-/tmp}"
STATE_FILE="${STATE_DIR}/wf-recorder-recording.state"
TARGET_DIR="${RECORDINGS_DIR:-${XDG_VIDEOS_DIR:-$HOME/Videos}/Screencasts}"
LOG_FILE="${STATE_DIR}/wf-recorder.log"

show_help() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Toggle screen recording for a selected region using slurp and wf-recorder.

Options:
  -a, --audio    Record audio alongside video
  -h, --help     Show this help message
EOF
  exit 0
}

# Stop active recording
stop_recording() {
  local pid="$1"
  local file_path="$2"
  local filename
  filename="$(basename "$file_path" 2>/dev/null || echo "Recording")"

  if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then
    kill -SIGINT "$pid" 2>/dev/null

    # Wait gracefully for wf-recorder to flush buffers and finalize the container
    local count=0
    while kill -0 "$pid" 2>/dev/null && [ "$count" -lt 50 ]; do
      sleep 0.1
      count=$((count + 1))
    done

    # Force kill if it failed to terminate within 5 seconds
    if kill -0 "$pid" 2>/dev/null; then
      kill -SIGKILL "$pid" 2>/dev/null
    fi
  fi

  rm -f "$STATE_FILE"

  # Clean up empty or corrupt files (e.g. aborted immediately)
  if [ -n "$file_path" ] && [ -f "$file_path" ]; then
    if [ ! -s "$file_path" ]; then
      rm -f "$file_path"
      notify-send -t 3000 -a "Screen Recorder" -i dialog-warning \
        "Screen recording cancelled" "Recording was empty and was discarded." 2>/dev/null || true
      return 0
    fi
  fi

  # Notify completion with quick actions if available
  if command -v notify-send >/dev/null 2>&1; then
    (
      action=$(notify-send -t 4000 -a "Screen Recorder" -i video-x-generic \
        --action="open=Open" --action="folder=Open Directory" \
        "Screen recording finished" "$filename saved" 2>/dev/null)
      case "$action" in
        open)
          if [ -n "$file_path" ] && [ -f "$file_path" ] && command -v xdg-open >/dev/null 2>&1; then
            xdg-open "$file_path" >/dev/null 2>&1
          fi
          ;;
        folder)
          if command -v xdg-open >/dev/null 2>&1; then
            xdg-open "$TARGET_DIR" >/dev/null 2>&1
          fi
          ;;
      esac
    ) &
  fi
}

# Start new recording
start_recording() {
  local audio_args=()
  for arg in "$@"; do
    case "$arg" in
      -a|--audio)
        audio_args=("-a")
        ;;
      -h|--help)
        show_help
        ;;
    esac
  done

  # Select region using slurp; exit quietly if cancelled (e.g. Esc pressed or right-click)
  local geometry
  geometry=$(slurp 2>/dev/null)
  local slurp_status=$?

  if [ $slurp_status -ne 0 ] || [ -z "$geometry" ]; then
    exit 0
  fi

  mkdir -p "$TARGET_DIR"

  local timestamp
  timestamp="$(date +'%Y-%m-%d_%H-%M-%S')"
  local filename="recording_${timestamp}.mp4"
  local file_path="${TARGET_DIR}/${filename}"

  # Default to widely compatible pixel format (yuv420p) unless overridden
  local codec_opts=()
  read -ra codec_opts <<< "${WF_RECORDER_OPTS:--x yuv420p}"

  # Launch wf-recorder directly outputting to target destination
  wf-recorder "${audio_args[@]}" "${codec_opts[@]}" -f "$file_path" -g "$geometry" >"$LOG_FILE" 2>&1 &
  local rec_pid=$!

  # Verify process started cleanly
  sleep 0.2
  if ! kill -0 "$rec_pid" 2>/dev/null; then
    notify-send -u critical -t 4000 -a "Screen Recorder" -i dialog-error \
      "Screen recording failed" "wf-recorder failed to start. Check $LOG_FILE" 2>/dev/null || true
    exit 1
  fi

  # Record PID and target path in user runtime state file
  printf "%s\n%s\n" "$rec_pid" "$file_path" > "$STATE_FILE"

  notify-send -t 2000 -a "Screen Recorder" -i media-record \
    "Screen recording started" "Recording region (${geometry})" 2>/dev/null || true
}

main() {
  # Quick dependency check
  for cmd in wf-recorder slurp; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
      notify-send -u critical -a "Screen Recorder" "Error" "'$cmd' is not installed." 2>/dev/null || true
      echo "Error: '$cmd' is not installed." >&2
      exit 1
    fi
  done

  # Check if recording is active via state file
  if [ -f "$STATE_FILE" ]; then
    local rec_pid="" file_path=""
    {
      read -r rec_pid
      read -r file_path
    } < "$STATE_FILE"

    if [ -n "$rec_pid" ] && kill -0 "$rec_pid" 2>/dev/null; then
      stop_recording "$rec_pid" "$file_path"
      exit 0
    else
      # Stale state file (process terminated elsewhere)
      rm -f "$STATE_FILE"
    fi
  fi

  # Fallback: check if any wf-recorder process is active for current user
  local active_pids
  active_pids=$(pgrep -u "$USER" -x wf-recorder 2>/dev/null)
  if [ -n "$active_pids" ]; then
    for pid in $active_pids; do
      stop_recording "$pid" ""
    done
    exit 0
  fi

  start_recording "$@"
}

main "$@"
