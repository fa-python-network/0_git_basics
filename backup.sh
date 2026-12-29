#!/usr/bin/env bash
# backup.sh - creates a compressed backup archive of a directory.
#
# Usage:
#   ./backup.sh [SOURCE_DIR] [BACKUP_DIR]
#
# Defaults:
#   SOURCE_DIR = $HOME/Documents
#   BACKUP_DIR = $HOME/backups
#
# Supported platforms: Linux, macOS and Git Bash on Windows.

set -euo pipefail

SOURCE_DIR="${1:-$HOME/Documents}"
BACKUP_DIR="${2:-$HOME/backups}"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: source directory does not exist: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
ARCHIVE="$BACKUP_DIR/backup_$(basename "$SOURCE_DIR")_$TIMESTAMP.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

echo "Backup created: $ARCHIVE"
