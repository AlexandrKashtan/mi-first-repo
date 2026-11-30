#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-local-test}"

scp compose.prod.yaml "$HOST":~/deploy/
ssh "$HOST" "cd ~/deploy && docker compose -f compose.prod.yaml pull"
ssh "$HOST" "cd ~/deploy && docker compose -f compose.prod.yaml run --rm app"
