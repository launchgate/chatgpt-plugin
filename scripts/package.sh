#!/usr/bin/env sh
# Build the upload zip for platform.openai.com → Plugins.
# It carries both manifests: plugin.json + mcp.json (Agent Plugins format,
# used by ChatGPT) and .codex-plugin/plugin.json + .mcp.json (Codex format).
# Only the files the plugin needs go in; docs and tooling stay out.
set -eu
cd "$(dirname "$0")/.."
version=$(node -p "require('./plugin.json').version")
out="dist/launchgate-${version}.zip"
files="plugin.json mcp.json .codex-plugin .mcp.json skills assets"
mkdir -p dist
rm -f "$out"
if command -v zip >/dev/null 2>&1; then
  zip -rq "$out" $files -x '*.DS_Store'
else
  python3 -m zipfile -c "$out" $files
fi
python3 -m zipfile -l "$out"
echo "Wrote $out"
