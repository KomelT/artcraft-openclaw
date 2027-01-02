#!/bin/sh
set -eu
dir=$(mktemp -d ./.artcraft-XXXXXXXX)
trap 'rm -rf "$dir"' EXIT
archive="$dir/$(npm pack --silent --offline --ignore-scripts --pack-destination "$dir")"
node scripts/check-pack.mjs "$archive"
if [ "${1:-}" = integration ]; then
  sh integration/run.sh "$archive"
fi
