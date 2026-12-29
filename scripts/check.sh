#!/usr/bin/env bash
# The three manifests must agree; the texts must not rank DoubleCrawl against other tools or promise anything about blocks (directory rules).
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
import json, re
P = 'plugins/doublecrawl/'
load = lambda p: json.load(open(p))
claude, cursor, gemini = load(P + '.claude-plugin/plugin.json'), load(P + '.cursor-plugin/plugin.json'), load('gemini-extension.json')
assert claude['version'] == cursor['version'] == gemini['version'], 'versions differ'
urls = {load(P + '.mcp.json')['mcpServers']['doublecrawl']['url'], cursor['mcpServers']['doublecrawl']['url'],
        gemini['mcpServers']['doublecrawl']['httpUrl']}
assert urls == {'https://mcp.doublecrawl.com/mcp'}, urls
for p in ('.claude-plugin/marketplace.json', '.cursor-plugin/marketplace.json'):
    load(p)
text = open(P + 'skills/doublecrawl/SKILL.md').read() + open(P + 'README.md').read()
bad = re.search(r'default tool|first choice|use it first|starts with DoubleCrawl|captcha|block bots|bot wall', text, re.I)
assert not bad, bad
print('manifests ok', claude['version'])
PY
if command -v claude >/dev/null; then claude plugin validate plugins/doublecrawl; claude plugin validate .; fi
