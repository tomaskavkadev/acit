#!/bin/bash
# PreToolUse guard: ask the user before actions that spend money, send messages
# or ship to production. Skills stay model-invocable; the approval moves to the
# one action that matters (Tab "Politika vyvolání": approve the action, not the skill).
#
# Claude Code and Antigravity get "ask", so the user sees the exact command.
# Codex does not support "ask" from PreToolUse (it marks the hook as failed and
# runs the command), so there the guard denies with a reason instead.
# Set ACIT_GUARD=off to disable, e.g. in a CI job that is meant to deploy.
set -u

command -v jq >/dev/null 2>&1 || exit 0
[ "${ACIT_GUARD:-on}" = "off" ] && exit 0
INPUT=$(cat)
# Claude Code / Codex send tool_name + tool_input; Antigravity sends toolCall.{name,args}.
TOOL=$(printf '%s' "$INPUT" | jq -r '.tool_name // .toolCall.name // empty')
HOST=claude
if printf '%s' "$INPUT" | jq -e 'has("toolCall") or has("hookEventName")' >/dev/null 2>&1; then
  HOST=antigravity
elif printf '%s' "$INPUT" | jq -e 'has("turn_id")' >/dev/null 2>&1 || { [ -n "${PLUGIN_ROOT:-}" ] && [ -z "${CLAUDE_PROJECT_DIR:-}" ]; }; then
  HOST=codex   # Codex adds turn_id and sets PLUGIN_ROOT for plugin hooks
fi
REASON=""

case "$TOOL" in
  Bash|shell|exec_command|local_shell|run_command) IS_SHELL=1 ;;
  *) IS_SHELL=0 ;;
esac

if [ "$IS_SHELL" = 1 ]; then
  CMD=$(printf '%s' "$INPUT" | jq -r '(.tool_input.command // .toolCall.args.CommandLine // .toolCall.args.command // "") | if type == "array" then join(" ") else . end')
  shopt -s nocasematch
  case "$CMD" in
    *"vercel"*"--prod"*|*"netlify deploy"*"--prod"*|*"fly deploy"*|*"flyctl deploy"*|\
    *"railway up"*|*"wrangler deploy"*|*"wrangler publish"*|*"firebase deploy"*|*"gcloud run deploy"*|\
    *"kubectl apply"*|*"kubectl delete"*|*"helm upgrade"*|*"helm install"*|\
    *"terraform apply"*|*"terraform destroy"*|*"pulumi up"*|*"pulumi destroy"*|*"cdk deploy"*|*"sst deploy"*)
      REASON="Deploys or changes live infrastructure." ;;
    *"npm publish"*|*"cargo publish"*|*"twine upload"*|*"gh release create"*)
      REASON="Publishes a package or release." ;;
    *"stripe "*" create"*|*"stripe refunds"*|*"stripe charges"*|*"stripe payouts"*|*"stripe subscriptions"*" cancel"*)
      REASON="Moves money or changes billing in Stripe." ;;
    *"sendmail "*|*"mail -s"*|*"api.resend.com"*|*"api.sendgrid.com"*|*"api.postmarkapp.com"*|*"/messages/send"*)
      REASON="Sends email to real recipients." ;;
  esac
  shopt -u nocasematch
else
  # MCP connector tools: mcp__<server>__<tool> or mcp__plugin_<p>_<server>__<tool>
  case "$TOOL" in
    mcp__*stripe*__*create*|mcp__*stripe*__*refund*|mcp__*stripe*__*cancel*|mcp__*stripe*__*update*|\
    mcp__*paddle*__*create*|mcp__*paddle*__*refund*|mcp__*fakturoid*__*create*|mcp__*fakturoid*__*send*)
      REASON="Changes billing or creates a payment document." ;;
    mcp__*mail*__*send*|mcp__*klaviyo*__*send*|mcp__*beehiiv*__*send*|\
    mcp__*intercom*__*reply*|mcp__*helpscout*__*reply*|mcp__*slack*__*post*|mcp__*hubspot*__*send*)
      REASON="Sends a message to people outside this session." ;;
    mcp__*vercel*__*deploy*|mcp__*supabase*__*apply_migration*|mcp__*supabase*__*delete*|mcp__*github*__*merge*)
      REASON="Ships or deletes something in production." ;;
  esac
fi

if [ -z "$REASON" ]; then
  [ "$HOST" = antigravity ] && echo '{"decision":"allow"}'
  exit 0
fi
MSG="ACIT guard: $REASON Approve only if this is intended."
if [ "$HOST" = codex ]; then
  MSG="ACIT guard: $REASON Codex cannot ask for approval, so this is blocked. If it is intended, run it yourself or set ACIT_GUARD=off for this session."
  jq -n --arg r "$MSG" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
elif [ "$HOST" = antigravity ]; then
  jq -n --arg r "$MSG" '{decision: "ask", reason: $r}'
else
  jq -n --arg r "$MSG" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "ask", permissionDecisionReason: $r}}'
fi
exit 0
