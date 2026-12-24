#!/usr/bin/env bash
# Run a plugin's checks: scripts/eval.sh <plugin> [claude plugin eval options]
#
# Claude only finds checks inside the plugin's folder, and the plugin directory
# refuses a plugin with that much text. So the checks live in evals/<plugin>/ and
# are run from a temporary copy with both together.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
plugin="${1:?Usage: scripts/eval.sh <plugin> [options]}"
shift

if [[ ! "$plugin" =~ ^[a-z0-9-]+$ || ! -f "$root/$plugin/.claude-plugin/plugin.json" ]]; then
    echo "No plugin called '$plugin'." >&2
    exit 1
fi

if [[ -z "$(find "$root/evals/$plugin" -name case.yaml -not -path '*/results/*' 2>/dev/null | head -n 1)" ]]; then
    echo "No checks found in evals/$plugin." >&2
    exit 1
fi

copy="$(mktemp -d)"
trap 'rm -rf "$copy"' EXIT

cp -R "$root/$plugin" "$copy/$plugin"
rm -rf "${copy:?}/$plugin/evals"
mkdir "$copy/$plugin/evals"
tar -C "$root/evals/$plugin" --exclude ./results -cf - . | tar -C "$copy/$plugin/evals" -xf -

results="$root/evals/$plugin/results/$(date +%Y-%m-%dT%H-%M-%S)"
mkdir -p "$results"

claude plugin eval "$copy/$plugin" --output-dir "$results" --ablation none --trust-plugin --no-publish "$@"
