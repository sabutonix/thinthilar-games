#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
git ls-files -z '*.js' | xargs -0 -n1 node --check
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
mkdir "$temp/pahaeli"
cp -R pahaeli/src "$temp/pahaeli/"
mkdir "$temp/tools"
cp tools/{common,build_page}.py "$temp/tools/"
python3 "$temp/tools/build_page.py"
cmp pahaeli/index.html "$temp/pahaeli/index.html" || {
  echo 'Run python3 tools/build_page.py and include pahaeli/index.html'
  exit 1
}
