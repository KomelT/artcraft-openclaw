import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { readFileSync } from 'node:fs';

const archive = process.argv[2];
const expected = ['README.md', 'assets/icon.png', 'index.mjs', 'openclaw.plugin.json',
  'package.json', 'skills/artcraft/SKILL.md'];
const entries = execFileSync('tar', ['-tzf', archive], { encoding: 'utf8' }).trim().split('\n');
assert.deepEqual(entries.sort(), expected.map(name => 'package/' + name).sort(), 'Unexpected npm archive contents');
const packed = {};
for (const name of expected) {
  const bytes = execFileSync('tar', ['-xOzf', archive, 'package/' + name]);
  assert.ok(bytes.length && bytes.equals(readFileSync(name)), 'Missing or changed: ' + name);
  if (name.endsWith('.json')) packed[name] = JSON.parse(bytes);
}
const pkg = packed['package.json'];
const plugin = packed['openclaw.plugin.json'];
assert.equal(pkg.name, '@komelt/artcraft');
assert.equal(plugin.id, 'artcraft');
assert.equal(plugin.version, pkg.version);
assert.deepEqual(pkg.openclaw.extensions, ['./index.mjs']);
assert.deepEqual(plugin.skills, ['./skills']);
assert.equal(plugin.activation.onStartup, false);
console.log('Verified', pkg.name, pkg.version, entries.length, 'packed files');
