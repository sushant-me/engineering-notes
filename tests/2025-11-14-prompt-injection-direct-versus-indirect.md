Asserts the blast-radius controls the note calls for: no tool in the agent's manifest has a side effect without an approval gate, and no tool declares a readable credential path such as `~/.aws` or `~/.ssh`.

```bash
#!/usr/bin/env bash
set -euo pipefail
MANIFEST=${MANIFEST:-/tmp/tools.json}
[ -s "$MANIFEST" ] || { echo "set MANIFEST to the tool manifest" >&2; exit 2; }
jq -e 'all(.tools[]; (if .side_effects then .requires_approval else true end))' \
  "$MANIFEST" >/dev/null || { echo "side-effecting tool without approval" >&2; exit 1; }
jq -e 'all(.tools[]; ((.reads // []) | all(test("(^|/)\\.(aws|ssh|config/gcloud)(/|$)") | not)))' \
  "$MANIFEST" >/dev/null || { echo "a tool can read a credential path" >&2; exit 1; }
echo "ok: no unapproved side effects, no credential paths readable"
```

Environment: bash and `jq`, plus the agent's tool manifest as JSON: `tools[]` entries carrying `side_effects` (boolean), `requires_approval` (boolean) and `reads` (array of paths or globs). Set `MANIFEST` to its location; the check ignores tools that declare no `reads` at all.
