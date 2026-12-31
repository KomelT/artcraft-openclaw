import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
test('caption import follows the chosen SRT language', () => {
  const skill = readFileSync(new URL('../skills/artcraft/SKILL.md', import.meta.url), 'utf8');
  const rule = skill.split(String.fromCharCode(10)).find(line => line.includes('captions.import'));
  assert.match(rule, /izbrani jezik podnapisov.*jezik odobrenega prepisa/);
  assert.match(rule, /language.*jezikovno kodo dejanskega besedila SRT/);
  assert.doesNotMatch(skill, /language\s*[:=]\s*['"]?sl\b/i);
});
