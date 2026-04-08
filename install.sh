#!/usr/bin/env bash
# Installs ACIT agents into a project for Codex, OpenCode, or Kilo Code.
# Usage: bash install.sh [target-project-dir]
# Default target: current directory.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-$(pwd)}"

install_dir() {
  local src="$1" dest="$2"
  mkdir -p "${dest}"
  rsync -a "${src}/" "${dest}/"
  printf 'Installed %s\n' "${dest}"
}

install_file() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "${dest}")"
  cp -p "${src}" "${dest}"
  printf 'Installed %s\n' "${dest}"
}

install_dir  "${SCRIPT_DIR}/.agents/agents" "${TARGET}/.agents/agents"
install_dir  "${SCRIPT_DIR}/.agents/skills" "${TARGET}/.agents/skills"
install_file "${SCRIPT_DIR}/.mcp.json"      "${TARGET}/.mcp.json"

printf '\nACIT agents installed in %s\n' "${TARGET}"
printf 'Agents: .agents/agents/  |  Skills: .agents/skills/  |  MCP: .mcp.json\n'
