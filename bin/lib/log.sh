#!/usr/bin/env bash
# Shared deploy-log palette for simox's bin/ scripts (sourced, not executed).
#
# Decoration only, never the sole carrier of meaning: every line keeps its
# textual prefix (ERROR:, WARNING:, deploy:, or the wording of a success), so
# a plain log stays readable. Red = fatal/error, yellow = warning, green =
# success, dim = routine progress. A leading ERROR:/WARNING: label is set in
# bold and the message stays normal weight. Color is emitted only when the
# line's destination is a TTY and NO_COLOR is unset, so redirected or piped
# logs stay plain text.
log_line() {  # log_line <sgr-code> <message>
  local code="$1" message="$2" label="" re='^(ERROR|WARNING): (.*)$'
  if [[ "$message" =~ $re ]]; then
    label="${BASH_REMATCH[1]}:"
    message="${BASH_REMATCH[2]}"
  fi
  if [ ! -t 1 ] || [ -n "${NO_COLOR:-}" ]; then
    if [ -n "$label" ]; then
      printf '%s %s\n' "$label" "$message"
    else
      printf '%s\n' "$message"
    fi
  elif [ -n "$label" ]; then
    printf '\033[1;%sm%s\033[0m \033[%sm%s\033[0m\n' "$code" "$label" "$code" "$message"
  else
    printf '\033[%sm%s\033[0m\n' "$code" "$message"
  fi
}
log_error() { log_line 31 "$*"; }
log_warn()  { log_line 33 "$*"; }
log_ok()    { log_line 32 "$*"; }
log_info()  { log_line 2 "$*"; }
