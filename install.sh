#!/usr/bin/env bash
# Install this ACIT plugin into Claude Code, Codex CLI and/or Antigravity CLI.
#
#   bash install.sh [claude] [codex] [antigravity]   # default: every CLI found on PATH
#
# claude       registers this checkout as a local marketplace and installs the plugin
# codex        same for Codex, then copies the generated subagents into ~/.codex/agents
#              (Codex plugins cannot ship subagents)
# antigravity  installs the generated package from dist/antigravity
#
# Run `python3 scripts/build-hosts.py .` (in the plugins repo) after changing
# skills, agents, hooks or .mcp.json so dist/ is current.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NAME="$(sed -n 's/^ *"name": *"\([^"]*\)".*/\1/p' "${ROOT}/.claude-plugin/plugin.json" | head -n 1)"
MP_DIR="${ACIT_MARKETPLACE_DIR:-${HOME}/.acit/marketplace}"
MP_NAME="acit-local"

targets=("$@")
if ((${#targets[@]} == 0)); then
  command -v claude >/dev/null 2>&1 && targets+=(claude)
  command -v codex >/dev/null 2>&1 && targets+=(codex)
  command -v agy >/dev/null 2>&1 && targets+=(antigravity)
fi
((${#targets[@]} > 0)) || { echo "No supported CLI found (claude, codex, agy)." >&2; exit 1; }

# Preflight: code-intel routes every search through ripgrep first. Claude Code bundles it; Codex does not.
if ! command -v rg >/dev/null 2>&1; then
  echo "warning: ripgrep (rg) not found. Install it (brew install ripgrep / apt install ripgrep) for fast," >&2
  echo "         .gitignore-aware code search, especially under Codex." >&2
fi
for tool in jq npx uvx; do
  command -v "${tool}" >/dev/null 2>&1 || echo "warning: ${tool} not found; hooks (jq) or MCP servers (npx: Context7, uvx: Serena) need it." >&2
done

# A local marketplace that points at this checkout; both Claude Code and Codex read it.
write_marketplace() {
  mkdir -p "${MP_DIR}/.claude-plugin" "${MP_DIR}/plugins"
  ln -sfn "${ROOT}" "${MP_DIR}/plugins/${NAME}"
  cat > "${MP_DIR}/.claude-plugin/marketplace.json" <<EOF
{
  "name": "${MP_NAME}",
  "owner": { "name": "local" },
  "plugins": [
    {
      "name": "${NAME}",
      "source": "./plugins/${NAME}",
      "description": "ACIT plugin from ${ROOT}",
      "category": "productivity",
      "policy": { "installation": "AVAILABLE", "authentication": "ON_INSTALL" }
    }
  ]
}
EOF
}

install_claude() {
  write_marketplace
  claude plugin marketplace add "${MP_DIR}" >/dev/null 2>&1 || claude plugin marketplace update "${MP_NAME}"
  claude plugin install "${NAME}@${MP_NAME}"
  echo "Claude Code: installed ${NAME}. Restart running sessions to load it."
}

install_codex() {
  write_marketplace
  # codex refuses to start when CODEX_HOME points to a directory that doesn't exist yet (fresh machine).
  mkdir -p "${CODEX_HOME:-${HOME}/.codex}"
  codex plugin marketplace add "${MP_DIR}" >/dev/null 2>&1 || true
  codex plugin add "${NAME}@${MP_NAME}"
  local dest="${CODEX_HOME:-${HOME}/.codex}/agents"
  mkdir -p "${dest}"
  rm -f "${dest}/${NAME}-"*.toml
  cp "${ROOT}/dist/codex/agents/"*.toml "${dest}/"
  echo "Codex: installed ${NAME} and $(ls "${ROOT}/dist/codex/agents" | wc -l | tr -d ' ') agents into ${dest}."
  echo "Codex: hooks start untrusted. Review and trust them once with /hooks in an interactive session."
}

install_antigravity() {
  [ -f "${ROOT}/dist/antigravity/.antigravity-plugin/plugin.json" ] || { echo "dist/antigravity missing; run scripts/build-hosts.py" >&2; exit 1; }
  agy plugin uninstall "${NAME}" >/dev/null 2>&1 || true
  agy plugin install "${ROOT}/dist/antigravity"
  echo "Antigravity: installed ${NAME}."
}

for t in "${targets[@]}"; do
  case "${t}" in
    claude) install_claude ;;
    codex) install_codex ;;
    antigravity|agy) install_antigravity ;;
    *) echo "Unknown target: ${t} (use claude, codex, antigravity)" >&2; exit 1 ;;
  esac
done
