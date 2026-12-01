#!/usr/bin/env bash
set -uo pipefail

LOG_FILE="${LOG_FILE:-$HOME/healthcheck.log}"
failed=0

log() {
  echo "$(date '+%F %T') $1" | tee -a "$LOG_FILE"
}

check_service() {
  local name="$1"
  shift
  for unit in "$@"; do
    if systemctl is-active --quiet "$unit"; then
      log "OK   $name ($unit активна)"
      return 0
    fi
  done
  log "FAIL $name не работает"
  failed=1
}

check_service "SSH" ssh.socket ssh.service
check_service "Docker" docker.service

if [ "$failed" -ne 0 ]; then
  log "Итог: есть проблемы"
  exit 1
fi

log "Итог: всё в порядке"