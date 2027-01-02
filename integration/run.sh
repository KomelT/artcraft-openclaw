#!/bin/sh
set -eu
export EXPECTED_VERSION=$(node -p 'require("./package.json").version')
project=artcraft-$(node -p 'crypto.randomUUID()')
compose() { docker compose -p "$project" -f integration/compose.yml "$@"; }
if [ -z "${ARTCRAFT_IMAGE:-}" ] && ! docker image inspect artcraft-test:2026.12.20 >/dev/null 2>&1; then
  docker build -t artcraft-test:2026.12.20 - < integration/Dockerfile
fi
trap 'compose down -v --timeout 2' EXIT
compose create --pull never gateway
id=$(compose ps -aq gateway)
docker cp "$1" "$id:/tmp/candidate.tgz"
docker cp integration/probe.sh "$id:/tmp/probe.sh"
timeout 250 docker start -a "$id"
test "$(docker inspect -f '{{.State.ExitCode}}' "$id")" = 0
