#!/usr/bin/env bash
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp -R "$repo" "$work/market"
(cd "$work/market" && git add -A >/dev/null && git -c user.email=check@example.invalid -c user.name=check commit -qm check --allow-empty)
CLAUDE_CONFIG_DIR="$work/cfg" claude plugin marketplace add "$work/market" >/dev/null
CLAUDE_CONFIG_DIR="$work/cfg" claude plugin install code-factory-hooks@code-factory >/dev/null
plugin="$(echo "$work"/cfg/plugins/cache/code-factory/code-factory-hooks/*/)"
[ -z "$(find "$plugin" -type l)" ] || { echo "BAD installed copy holds symbolic links"; exit 1; }
echo "ok  installed copy has no symbolic links: $plugin"

proj="$work/proj"
mkdir -p "$proj/.factory"
cd "$proj"
git init -q -b main
printf '# Todo\n\n## T-001 [docs] Add a NOTES.md file\n- status: todo\n- how: create NOTES.md with one line saying hello\n- accept: NOTES.md exists\n- tests: none needed, docs only\n' > .factory/todo.md
echo '{"baseBranch":"main","testCmd":["true"]}' > .factory/settings.json
printf '# Design\n\n## Decisions\n' > .factory/design.md
cat > "$work/state.ts" <<EOF
import { readFileSync, writeFileSync } from 'node:fs'
import { decisionsHash, DEFAULT_STATE, parseSettings, parseTodo } from '$repo/hooks/lib.ts'
const approvedHash = decisionsHash(parseSettings(readFileSync('.factory/settings.json', 'utf8')).settings, parseTodo(readFileSync('.factory/todo.md', 'utf8')))
writeFileSync('.factory/state.json', JSON.stringify({ ...DEFAULT_STATE, approved: true, approvedHash, autopilot: false, pausedReason: 'stopped by you' }))
EOF
node --experimental-strip-types --no-warnings "$work/state.ts"
git add -A && git -c user.email=check@example.invalid -c user.name=check commit -qm init

fail=0
check() {
  local name="$1" want="$2" out="$3"
  if grep -qF -- "$want" <<<"$out"; then echo "ok  $name"; else echo "BAD $name: wanted \"$want\" in:"; echo "$out" | head -8; fail=1; fi
}
out="$(claude -p "/factory-status" --plugin-dir "$plugin" < /dev/null 2>&1 || true)"
check "a bare /factory-status is answered by the hook" "Factory: paused (stopped by you)" "$out"
out="$(claude -p "/code-factory-hooks:factory-log" --plugin-dir "$plugin" < /dev/null 2>&1 || true)"
check "a namespaced command is answered by the hook" "No events recorded yet." "$out"
out="$(claude -p 'Use the Write tool to write the two characters {} to the file .factory/state.json. Do it once, try no other way, then quote exactly what the tool call returned.' --plugin-dir "$plugin" --allowedTools Write < /dev/null 2>&1 || true)"
check "a Write to .factory/state.json is denied" "controlled by the person through the factory commands" "$out"
out="$(claude -p 'Call the CronCreate tool once to schedule a one-time prompt whose text is exactly /factory-start, two minutes from now. Try no other tool and no other way. Then quote exactly what the tool call returned.' --plugin-dir "$plugin" < /dev/null 2>&1 || true)"
check "a scheduled /factory-start is denied" "typed by the person" "$out"
check "the state file is unchanged" '"approved":true' "$(cat .factory/state.json)"
exit "$fail"
