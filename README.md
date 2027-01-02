# ArtCraft

Declarative OpenClaw skill, not a tool provider. FilmCraft is a separate local CLI.

- Node 24, npm and GNU tar: run `npm run verify` for syntax, regression tests and an offline check of the actual npm tarball. No dependency installation required. For archive mismatches, check package.json files, manifest version and skills/artcraft/SKILL.md.
- Required before release: `npm run test:integration` on Linux with Docker and Compose v2+. This runs a fresh network-isolated Gateway, checks skill discovery, directly probes a synthetic FilmCraft CLI and verifies Gateway exec denial before CLI contact. It does not test real media or model behavior.

The first run builds an image with OpenClaw 2026.12.20 (requires registry access). For offline use, set `ARTCRAFT_IMAGE` to a trusted local image with that CLI, Node, sh and cmp. No ports or host mounts are needed. If `AC_SKILL` fails, check the plugin skills path and enabled state. If exec denial fails, inspect Gateway tool policy; do not grant exec to make the test pass.
