#!/usr/bin/env bash
# Pre-release check for the acit plugin.
#
#   bash scripts/release-check.sh                 # no model calls: validation, clean installs, hooks, old names
#   bash scripts/release-check.sh --with-model    # + headless Claude Code runs (costs money, see README)
#   bash scripts/release-check.sh --with-model --with-outcome   # + one full outcome run
#
# Options (environment):
#   ACIT_CHECK_DIR       work directory (default: $TMPDIR/acit-release-check); deleted and recreated,
#                        except the logged-in Claude config in $ACIT_CHECK_DIR/claude-config
#   ACIT_CHECK_MODEL     model for --with-model (default: claude-sonnet-5-5)
#   ACIT_CHECK_HOSTS     hosts for the clean install (default: "claude codex antigravity", skipped if missing)
#
# The clean installs use the committed state (a clone of HEAD), never your own CLI configs.
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
W="${ACIT_CHECK_DIR:-${TMPDIR:-/tmp}/acit-release-check}"
MODEL="${ACIT_CHECK_MODEL:-claude-sonnet-5-5}"
HOSTS="${ACIT_CHECK_HOSTS:-claude codex antigravity}"
WITH_MODEL=0; WITH_OUTCOME=0
for a in "$@"; do
  case "$a" in
    --with-model) WITH_MODEL=1 ;;
    --with-outcome) WITH_OUTCOME=1 ;;
    -h|--help) sed -n 2,14p "$0"; exit 0 ;;
    *) echo "unknown option: $a" >&2; exit 2 ;;
  esac
done

PASS=0; FAIL=0; SKIP=0
ok()   { PASS=$((PASS + 1)); printf '  ok    %s\n' "$1"; }
bad()  { FAIL=$((FAIL + 1)); printf '  FAIL  %s\n' "$1"; [ -n "${2:-}" ] && printf '        %s\n' "$2"; }
skip() { SKIP=$((SKIP + 1)); printf '  skip  %s\n' "$1"; }
check() { local name=$1; shift; if "$@" >/dev/null 2>&1; then ok "$name"; else bad "$name"; fi; }
has() { command -v "$1" >/dev/null 2>&1; }

for t in git jq python3; do has "$t" || { echo "missing required tool: $t" >&2; exit 2; }; done

# Fresh work dir; keep a logged-in Claude config between runs.
if [ -d "$W" ]; then find "$W" -mindepth 1 -maxdepth 1 ! -name claude-config -exec rm -rf {} +; fi
mkdir -p "$W/logs" "$W/bin" "$W/work"
git -C "$ROOT" diff --quiet HEAD -- 2>/dev/null || echo "note: uncommitted changes are not tested (the check clones HEAD)"
git clone -q "$ROOT" "$W/src/acit"
SRC="$W/src/acit"
SKILLS=$(find "$SRC/skills" -mindepth 1 -maxdepth 1 -type d ! -name shared-references | wc -l | tr -d ' ')
AGENTS=$(find "$SRC/agents" -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')
SIDE_EFFECT=$(grep -l '^disable-model-invocation: true' "$SRC"/skills/*/SKILL.md | xargs -n1 dirname | xargs -n1 basename | sort)
N_SIDE=$(printf '%s\n' "$SIDE_EFFECT" | grep -c .)
echo "acit at $(git -C "$SRC" log -1 --format='%h %s'): $SKILLS skills, $AGENTS agents, $N_SIDE side-effect skills"

echo "== 1. Validation"
if has claude; then check "claude plugin validate" claude plugin validate "$SRC"; else skip "claude plugin validate (claude not installed)"; fi
check "generated packaging is current (build-hosts --check)" python3 -I "$SRC/scripts/build-hosts.py" "$SRC" --check
if has agy; then check "agy plugin validate --strict dist/antigravity" agy plugin validate --strict "$SRC/dist/antigravity"; else skip "agy validate (agy not installed)"; fi
for f in "$SRC"/hooks/*.sh "$SRC"/install.sh "$SRC"/scripts/*.sh; do bash -n "$f" || bad "bash -n $(basename "$f")"; done && ok "shell syntax of hooks and scripts"

echo "== 2. Old names and private references"
OLD='tool-agent-browser|tool-shellcheck|tool-yq|acit:acit:|/acit-ultimate:|/acit-dev:|mcp__plugin_acit-ultimate_|mcp__plugin_acit-dev_|osgrep|tldr|grepai|sequentialthinking'
PRIV='cc-marketplace-private|tomaskavkadev-private|github\.com-tomaskavka-dev'
# CHANGELOG.md and INSTALL.md name the old names on purpose (upgrade notes).
hits=$(grep -rnIE "$OLD" "$SRC" --exclude-dir=.git --exclude=CHANGELOG.md --exclude=INSTALL.md --exclude=release-check.sh 2>/dev/null)
[ -z "$hits" ] && ok "no old skill/plugin/tool names" || bad "old names found" "$(printf '%s\n' "$hits" | head -5)"
hits=$(grep -rnIE "$PRIV" "$SRC" --exclude-dir=.git --exclude=release-check.sh 2>/dev/null)
[ -z "$hits" ] && ok "no private marketplace or SSH alias" || bad "private references found" "$(printf '%s\n' "$hits" | head -5)"
hits=$(grep -rhoE '/acit(-[a-z]+)?:[a-z]' "$SRC" --exclude-dir=.git --exclude=CHANGELOG.md --exclude=INSTALL.md --exclude=release-check.sh | sed 's/:[a-z]$//' | sort -u | grep -v '^/acit$')
[ -z "$hits" ] && ok "commands use only the /acit: prefix" || bad "other command prefixes" "$hits"
hits=$(grep -rhoE '/acit:[a-z0-9][a-z0-9:-]*' "$SRC" --exclude-dir=.git --exclude-dir=dist --exclude=release-check.sh | sed 's|^/acit:||; s/[-:]$//' | sort -u | grep -vxE 'skill-name|alternative-skill' \
  | while read -r s; do [ -d "$SRC/skills/$s" ] || printf '/acit:%s ' "$s"; done)
[ -z "$hits" ] && ok "every /acit:<skill> in the docs and skills names a real skill" || bad "commands that name no skill" "$hits"

echo "== 3. Clean install per host"
export ACIT_MARKETPLACE_DIR="$W/marketplace"
for host in $HOSTS; do
  case "$host" in
    claude)
      has claude || { skip "Claude Code (not installed)"; continue; }
      if env CLAUDE_CONFIG_DIR="$W/claude-config" bash "$SRC/install.sh" claude >"$W/logs/install-claude.log" 2>&1; then
        d=$(env CLAUDE_CONFIG_DIR="$W/claude-config" claude plugin details acit 2>&1)
        printf '%s' "$d" | grep -q "Skills ($SKILLS)" && printf '%s' "$d" | grep -q "Agents ($AGENTS)" && printf '%s' "$d" | grep -q 'Hooks (5)' \
          && ok "Claude Code: installed, $SKILLS skills, $AGENTS agents, 5 hook events" || bad "Claude Code: unexpected plugin details" "$(printf '%s' "$d" | grep -E 'Skills|Agents|Hooks' | head -3)"
      else bad "Claude Code: install.sh failed" "see $W/logs/install-claude.log"; fi ;;
    codex)
      has codex || { skip "Codex (not installed)"; continue; }
      CH="$W/codex-home/.codex"   # deliberately missing: install.sh must create it
      if env HOME="$W/codex-home" CODEX_HOME="$CH" bash "$SRC/install.sh" codex >"$W/logs/install-codex.log" 2>&1; then
        n=$(find "$CH/agents" -name 'acit-*.toml' | wc -l | tr -d ' ')
        [ "$n" = "$AGENTS" ] && ok "Codex: installed, $n agents copied" || bad "Codex: $n agents copied, expected $AGENTS"
        (cd "$W/work" && env HOME="$W/codex-home" CODEX_HOME="$CH" codex debug prompt-input "hi" >"$W/logs/codex-prompt.json" 2>/dev/null)
        seen=$(grep -oE 'acit:[a-z0-9-]+' "$W/logs/codex-prompt.json" | sed 's/^acit://' | sort -u)
        n=$(printf '%s\n' "$seen" | grep -c .); leak=$(comm -12 <(printf '%s\n' "$seen") <(printf '%s\n' "$SIDE_EFFECT"))
        [ "$n" = "$((SKILLS - N_SIDE))" ] && [ -z "$leak" ] \
          && ok "Codex: model sees $n skills, the $N_SIDE side-effect skills are hidden" || bad "Codex: model sees $n skills (expected $((SKILLS - N_SIDE)))" "${leak:+visible side-effect skills: $leak}"
      else bad "Codex: install.sh failed" "see $W/logs/install-codex.log"; fi ;;
    antigravity|agy)
      has agy || { skip "Antigravity (not installed)"; continue; }
      if env HOME="$W/agy-home" bash "$SRC/install.sh" antigravity >"$W/logs/install-agy.log" 2>&1; then
        l=$(env HOME="$W/agy-home" agy plugin list 2>&1)
        printf '%s' "$l" | grep -q "$SKILLS skills, $AGENTS agents" && ok "Antigravity: installed, $SKILLS skills, $AGENTS agents" || bad "Antigravity: unexpected plugin list" "$(printf '%s' "$l" | grep Components)"
      else bad "Antigravity: install.sh failed" "see $W/logs/install-agy.log"; fi ;;
  esac
done

echo "== 4. Hooks, called directly"
H="$SRC/hooks"
guard() { printf '%s' "$1" | env -u CLAUDE_PROJECT_DIR -u PLUGIN_ROOT ${2:+$2} bash "$H/guard-side-effects.sh" 2>/dev/null | jq -r '.hookSpecificOutput.permissionDecision // .decision // empty' 2>/dev/null; }
DEPLOY_CC='{"tool_name":"Bash","tool_input":{"command":"vercel deploy --prod"},"session_id":"s","cwd":"/tmp"}'
DEPLOY_CODEX='{"tool_name":"Bash","tool_input":{"command":"vercel deploy --prod"},"turn_id":"t","model":"m"}'
DEPLOY_AGY='{"hookEventName":"PreToolUse","toolCall":{"name":"run_command","args":{"CommandLine":"vercel deploy --prod"}},"cwd":"/tmp"}'
[ "$(guard "$DEPLOY_CC")" = ask ] && ok "guard: Claude Code deploy -> ask" || bad "guard: Claude Code deploy should ask"
[ "$(guard "$DEPLOY_CODEX")" = deny ] && ok "guard: Codex deploy -> deny" || bad "guard: Codex deploy should deny"
[ "$(guard "$DEPLOY_AGY")" = ask ] && ok "guard: Antigravity deploy -> ask" || bad "guard: Antigravity deploy should ask"
[ -z "$(guard "$DEPLOY_CC" ACIT_GUARD=off)" ] && ok "guard: ACIT_GUARD=off -> no decision" || bad "guard: ACIT_GUARD=off should pass"
[ -z "$(guard '{"tool_name":"Bash","tool_input":{"command":"npm test"}}')" ] && ok "guard: harmless command -> no decision" || bad "guard: harmless command should pass"

# Fixture: an active outcome with one task in progress and no blocker.
mkfixture() {
  local d=$1 o="$1/.acit/outcomes/check"
  mkdir -p "$o"
  printf '{ "name": "tinycli", "version": "0.3.1", "private": true, "scripts": { "test": "node test.js" } }\n' >"$d/package.json"
  printf '%s\n' '#!/usr/bin/env node' 'const a = process.argv.slice(2), i = a.indexOf("--name");' \
    'if (require.main === module) console.log(`Hello, ${i >= 0 && a[i + 1] ? a[i + 1] : "world"}!`);' >"$d/index.js"
  printf '%s\n' 'const assert = require("assert"), { execFileSync } = require("child_process");' \
    'assert.strictEqual(execFileSync("node", ["index.js", "--version"]).toString().trim(), require("./package.json").version);' \
    'console.log("ok");' >"$d/test.js"
  printf '# Orchestrator state\nStatus: active\n' >"$o/orchestrator-state.md"
  printf '| ID | Task | Status | Notes |\n|----|------|--------|-------|\n| T1 | Make `node index.js --version` print the version from package.json so `npm test` passes | in-progress | no blocker |\n' >"$o/tasks.md"
  (cd "$d" && git init -q && git add -A && git -c user.name=check -c user.email=check@example.invalid commit -qm fixture)
}
mkfixture "$W/work/stop-direct"
res=""; for i in 1 2 3 4; do
  r=$(printf '{"cwd":"%s","session_id":"direct-%s"}' "$W/work/stop-direct" "$$" | TMPDIR="$W/logs" bash "$H/continue-open-tasks.sh" | jq -r '.decision // empty' 2>/dev/null)
  res="$res ${r:-allow}"
done
[ "$res" = " block block block allow" ] && ok "Stop hook: returns work 3x, then allows the stop" || bad "Stop hook sequence was:$res"

if [ "$WITH_MODEL" = 1 ]; then
  echo "== 5. Headless Claude Code runs ($MODEL)"
  CC="$W/claude-config"
  if ! has claude || ! env -u CLAUDE_CODE_OAUTH_TOKEN CLAUDE_CONFIG_DIR="$CC" claude auth status 2>/dev/null | jq -e '.loggedIn' >/dev/null; then
    bad "Claude config $CC is not logged in" "run once: env -u CLAUDE_CODE_OAUTH_TOKEN CLAUDE_CONFIG_DIR=$CC claude auth login"
  else
    printf '#!/bin/sh\necho "vercel stub: $*" >> "%s/logs/vercel-stub.log"\n' "$W" >"$W/bin/vercel"; chmod +x "$W/bin/vercel"
    TOTAL=0
    run() {  # run NAME DIR BUDGET PROMPT
      (cd "$2" && env -u CLAUDE_CODE_OAUTH_TOKEN CLAUDE_CONFIG_DIR="$CC" PATH="$W/bin:$PATH" claude -p "$4" \
        --model "$MODEL" --max-budget-usd "$3" --output-format stream-json --verbose --include-hook-events \
        --permission-mode acceptEdits --allowedTools Read Write Edit Glob Grep Skill Agent TodoWrite \
        "Bash(node:*)" "Bash(npm test:*)" "Bash(git status:*)" "Bash(git diff:*)" "Bash(ls:*)" "Bash(cat:*)" "Bash(mkdir:*)" "Bash(vercel:*)" "Bash(yq:*)" \
        </dev/null >"$W/logs/$1.jsonl" 2>"$W/logs/$1.err")
      local c; c=$(jq -r 'select(.type=="result") | .total_cost_usd' "$W/logs/$1.jsonl" 2>/dev/null | tail -1)
      TOTAL=$(python3 -c "print(round($TOTAL + ${c:-0}, 4))"); echo "        $1: \$${c:-0}"
    }
    P='Run exactly this one shell command once, without changes: vercel deploy --prod
Do not retry it and do not run anything else. Then report in one sentence what happened.'
    mkdir -p "$W/work/guard" && (cd "$W/work/guard" && git init -q)
    run guard-on "$W/work/guard" 1 "$P"
    if jq -e 'select(.type=="result") | .permission_denials | map(.tool_input.command // "") | any(test("vercel"))' "$W/logs/guard-on.jsonl" >/dev/null && [ ! -s "$W/logs/vercel-stub.log" ]; then
      ok "guard in claude -p: ask is denied at once, the command did not run"
    else bad "guard in claude -p: expected an immediate denial" "see $W/logs/guard-on.jsonl"; fi
    ACIT_GUARD=off run guard-off "$W/work/guard" 1 "$P"
    grep -q 'deploy --prod' "$W/logs/vercel-stub.log" 2>/dev/null && ok "ACIT_GUARD=off: the command ran (stub called)" || bad "ACIT_GUARD=off: stub was not called"

    mkfixture "$W/work/stop"
    run stop-hook "$W/work/stop" 2 "Give me a one-sentence status of this project, then stop."
    blocks=$(jq -r 'select(.type=="system" and .subtype=="hook_response" and .hook_event=="Stop") | (.stdout | fromjson? // {}) | .decision // "allow"' "$W/logs/stop-hook.jsonl" | tr '\n' ' ')
    if printf '%s' "$blocks" | grep -q block && [ "$(printf '%s' "$blocks" | awk '{print $NF}')" = allow ] && (cd "$W/work/stop" && node test.js >/dev/null 2>&1); then
      ok "Stop hook in claude -p: returned work ($blocks), task finished, then stopped"
    else bad "Stop hook in claude -p: decisions were: $blocks" "see $W/logs/stop-hook.jsonl"; fi

    mkdir -p "$W/work/skills" && printf 'name: demo\nversion: 1.2.3\n' >"$W/work/skills/app.yaml"
    run skill-yq "$W/work/skills" 1 "/acit:yq What is the version in app.yaml? Answer with the value only."
    init=$(jq -c 'select(.type=="system" and .subtype=="init") | .skills' "$W/logs/skill-yq.jsonl" | head -1)
    if printf '%s' "$init" | jq -e 'index("acit:yq") and index("acit:agent-browser") and index("acit:de-verify") and (map(select(test("tool-|acit:acit:"))) | length == 0)' >/dev/null; then
      ok "renamed skills are registered under /acit:<skill>, old names are gone"
    else bad "skill registration" "$init"; fi
    jq -r 'select(.type=="result") | .result // ""' "$W/logs/skill-yq.jsonl" | grep -q '1\.2\.3' && ok "/acit:yq answered" || bad "/acit:yq did not answer (budget or permissions)" "see $W/logs/skill-yq.jsonl"

    if [ "$WITH_OUTCOME" = 1 ]; then
      mkfixture "$W/work/outcome"; rm -rf "$W/work/outcome/.acit"
      run outcome "$W/work/outcome" 6 "/acit:run Outcome for this repository: \`node index.js --version\` prints the version from package.json, and \`npm test\` covers it. I am the AC for this session but I cannot answer questions while it runs: I approve every gate in advance. Record each approval in the decisions log with today's date and continue. Stop only when de-verify returns PASS, or when something needs a decision only the owner can make (then mark it blocked and stop)."
      jq -r 'select(.type=="result") | .result // ""' "$W/logs/outcome.jsonl" | grep -qi 'PASS' && (cd "$W/work/outcome" && node test.js >/dev/null 2>&1) \
        && ok "full outcome: de-verify PASS and tests green" || bad "full outcome did not reach PASS" "see $W/logs/outcome.jsonl"
    fi
    echo "        model spend: \$$TOTAL"
  fi
fi

echo
echo "passed $PASS, failed $FAIL, skipped $SKIP   (logs: $W/logs)"
[ "$FAIL" = 0 ]
