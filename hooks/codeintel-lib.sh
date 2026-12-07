#!/bin/bash
# Shared helpers for the code-intel hooks. Sourced, not executed.

# Print the project root the code-intel tools should operate on, or fail.
#
# The root is the git top-level of the session's cwd. Outside a git repository,
# and for $HOME itself, there is no project: running there would index the whole
# home directory (osgrep, tldr and codegraph all treat their cwd as the project).
codeintel_project_root() {
  local dir=$1 root
  [ -n "$dir" ] && [ -d "$dir" ] || return 1
  root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || return 1
  [ -n "$root" ] || return 1
  root=$(cd "$root" && pwd -P) || return 1
  [ "$root" = "$(cd "$HOME" && pwd -P)" ] && return 1
  [ "$root" = "/" ] && return 1
  printf '%s\n' "$root"
}

# Print the working directory of a process.
codeintel_process_cwd() {
  if [ -e "/proc/$1/cwd" ]; then
    readlink "/proc/$1/cwd" 2>/dev/null
  else
    lsof -a -p "$1" -d cwd -Fn 2>/dev/null | sed -n 's/^n//p'
  fi
}

# Succeed when osgrep is already serving or indexing <root>.
#
# `osgrep serve status` is not usable for this: it reads ~/.osgrep/servers.json,
# which does not reliably list running servers, so every session started another
# daemon. A running `osgrep serve` is found instead by its working directory,
# which is the project root it watches.
#
# <root>/.osgrep/LOCK is checked too, for a plain `osgrep index` in progress. It
# is not enough on its own: serve holds it only while syncing, not while idle.
# A LOCK whose PID is dead, or now belongs to a non-osgrep process (PIDs are
# reused after a reboot), is stale. osgrep itself only checks that the PID is
# alive, so a recycled PID blocks every later `serve` with "lock already held".
# Stale locks are removed here.
codeintel_osgrep_busy() {
  local root=$1 lock="$1/.osgrep/LOCK" pid
  for pid in $(pgrep -f 'osgrep serve' 2>/dev/null); do
    [ "$(codeintel_process_cwd "$pid")" = "$root" ] && return 0
  done
  [ -f "$lock" ] || return 1
  pid=$(head -n 1 "$lock" 2>/dev/null | tr -cd '0-9')
  if [ -n "$pid" ] && ps -p "$pid" -o command= 2>/dev/null | grep -q osgrep; then
    return 0
  fi
  rm -f "$lock" 2>/dev/null
  return 1
}
