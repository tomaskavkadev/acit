#!/bin/bash
# Shared helpers for the code-intel hooks. Sourced, not executed.

# Print the project root the code-intel tools should operate on, or fail.
#
# The root is the git top-level of the session's cwd. Outside a git repository,
# and for $HOME itself, there is no project: running there would index the whole
# home directory (codegraph treats its cwd as the project).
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
