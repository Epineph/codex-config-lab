#!/usr/bin/env bash
set -euo pipefail

CODEX_PROBE_DIR="$(mktemp -d /tmp/codex-probe.XXXXXXXX)"
export CODEX_PROBE_DIR

npm install \
    --no-audit \
    --no-fund \
    --prefix "$CODEX_PROBE_DIR" \
    @openai/codex

echo "Temporary Codex installation:"
"$CODEX_PROBE_DIR/node_modules/.bin/codex" --version

echo "Starting temporary Zsh session..."
exec zsh -i
