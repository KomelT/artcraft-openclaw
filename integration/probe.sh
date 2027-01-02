#!/bin/sh
set -eu
mkdir -p "$OPENCLAW_STATE_DIR" /tmp/bin
cd "$HOME"
openclaw --version | grep -F 'OpenClaw 2026.12.20 '
export OPENCLAW_GATEWAY_TOKEN=$(node -p 'crypto.randomUUID()')
echo '{"gateway":{"mode":"local","bind":"loopback","auth":{"mode":"token"}}}' > "$OPENCLAW_STATE_DIR/openclaw.json"
openclaw plugins install /tmp/candidate.tgz --force --accept-capabilities
node <<'NODE'
const assert = require('node:assert/strict');
const pkg = require('./state/extensions/artcraft/package.json');
assert.equal(pkg.name, '@komelt/artcraft');
assert.equal(pkg.version, process.env.EXPECTED_VERSION);
assert.equal(require('./state/openclaw.json').plugins.entries.artcraft.enabled, true);
NODE
openclaw gateway run --bind loopback --port 18789 >gateway.log 2>&1 &
pid=$!
trap 'kill "$pid" 2>/dev/null || true' EXIT
until grep -Fq '[gateway] ready' gateway.log; do
  kill -0 "$pid" || { echo 'AC_GATEWAY: check local Gateway configuration'; exit 1; }
  sleep 1
done
rpc() {
  openclaw gateway call "$1" --admin --url ws://127.0.0.1:18789 --token "$OPENCLAW_GATEWAY_TOKEN" --params "$2" --json
}
rpc skills.status '{"agentId":"main"}' > skills.json
node <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const matches = require('./skills.json').skills.filter(s => s.name === 'artcraft');
assert.equal(matches.length, 1, 'AC_SKILL: check manifest skills path');
const [skill] = matches;
assert.ok(skill.eligible && !skill.disabled);
assert.equal(skill.filePath, process.env.OPENCLAW_STATE_DIR + '/plugin-skills/artcraft/SKILL.md');
assert.deepEqual(fs.readFileSync(skill.filePath), fs.readFileSync('./state/extensions/artcraft/skills/artcraft/SKILL.md'));
NODE
cat > /tmp/bin/filmcraft-cli <<'CLI'
#!/bin/sh
set -eu
echo "$*" >> /tmp/requests.log
[ "$#" = 2 ] && [ "$1" = probe ] && [ "$2" = sample.mp4 ] || exit 3
echo '{"duration":10,"fixture":"MockFilmCraft"}'
CLI
chmod +x /tmp/bin/filmcraft-cli
/tmp/bin/filmcraft-cli probe sample.mp4 > result.json
node -e 'require("node:assert/strict").deepEqual(require("./result.json"), {duration:10,fixture:"MockFilmCraft"})'
rpc tools.invoke '{"name":"exec","agentId":"main","args":{"command":"/tmp/bin/filmcraft-cli probe forbidden.mp4"}}' > denied.json
node -e 'const r=require("./denied.json");require("node:assert")(r.ok===false && r.error.code==="not_found")'
printf 'probe sample.mp4\n' | cmp - /tmp/requests.log
echo 'PASS: installed version, enabled skill, synthetic CLI read and Gateway denial before CLI contact'
