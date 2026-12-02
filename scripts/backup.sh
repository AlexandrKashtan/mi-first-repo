#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-}"
DEST="${2:-$HOME/backups}"
KEEP="${3:-3}"

usage() {
  echo "Использование: $0 <папка-источник> [папка-для-копий] [сколько-хранить]"
  exit 1
}

[ -z "$SRC" ] && usage

if [ ! -d "$SRC" ]; then
  echo "Ошибка: папка '$SRC' не найдена" >&2
  exit 2
fi

mkdir -p "$DEST"

NAME="$(basename "$SRC")"
STAMP="$(date +%Y%m%d-%H%M%S)"
FILE="$DEST/${NAME}-${STAMP}.tar.gz"

tar -czf "$FILE" -C "$(dirname "$SRC")" "$NAME"
echo "Создана копия: $FILE"

count=0
for old in $(ls -1t "$DEST"/"$NAME"-*.tar.gz); do
  count=$((count + 1))
  if [ "$count" -gt "$KEEP" ]; then
    rm -- "$old"
    echo "Удалена старая копия: $old"
  fi
done