import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';

const skill = readFileSync('skills/artcraft/SKILL.md', 'utf8');

test('ArtCraft discovery metadata advertises FilmCraft', () => {
  assert.match(skill, /^---\nname: artcraft\ndescription: "[^\n]*FilmCraft[^\n]*"\n---\n/);
});

test('FilmCraft distinguishes read-only probe, synthetic demo and working copies', () => {
  assert.match(skill, /filmcraft-cli probe/);
  assert.match(skill, /filmcraft-cli --demo --save-as .*\.fcproj run -/);
  assert.match(skill, /delovno kopijo.*--project.*ne uporabljaj.*--demo/);
});
