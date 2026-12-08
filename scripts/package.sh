#!/usr/bin/env sh
# Build the upload zip for platform.openai.com → Plugins.
# Only the files the plugin needs go in; docs and tooling stay out.
set -eu
cd "$(dirname "$0")/.."
version=$(node -p "require('./plugin.json').version")
out="dist/launchgate-${version}.zip"
mkdir -p dist
rm -f "$out"
if command -v zip >/dev/null 2>&1; then
  zip -rq "$out" plugin.json mcp.json skills assets -x '*.DS_Store'
else
  python3 -m zipfile -c "$out" plugin.json mcp.json skills assets
fi
python3 -m zipfile -l "$out"
echo "Wrote $out"
