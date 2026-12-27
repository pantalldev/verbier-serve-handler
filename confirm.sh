#!/bin/bash
# Triggers the reported bug directly, to show whether an image really has it. Separate from Verbier's test.
set -euo pipefail
image=$1
id=$(docker run -d -p 127.0.0.1:0:3000 "$image"); trap 'docker rm -f "$id" >/dev/null' EXIT
base="http://$(docker port "$id" 3000 | head -1)"
curl -s --retry 20 --retry-all-errors --retry-delay 1 -o /dev/null "$base/docs.md"
echo "$image lists: $(curl -s -H 'accept: application/json' "$base/" | jq -r '[.files[].base] | join("  ")')"
