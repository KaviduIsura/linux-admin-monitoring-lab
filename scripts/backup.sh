#!/usr/bin/env bash

set -euo pipefail

# Source folder to back up
SRC="${1:-/etc}"

# Backup destination
DEST="${2:-$HOME/backups}"

# Keep the latest 7 backups
KEEP=7

# Create a timestamp
STAMP=$(date +%Y-%m-%d_%H-%M-%S)

# Create destination folder
mkdir -p "$DEST"

# Create compressed backup
if [[ "$SRC" == "/etc" ]]; then
    sudo tar -czf "$DEST/backup_$STAMP.tar.gz" \
        -C "$(dirname "$SRC")" "$(basename "$SRC")"

    sudo chown "$(id -u):$(id -g)" "$DEST/backup_$STAMP.tar.gz"
else
    tar -czf "$DEST/backup_$STAMP.tar.gz" \
        -C "$(dirname "$SRC")" "$(basename "$SRC")"
fi

# Record backup activity
echo "$(date '+%Y-%m-%d %H:%M:%S') SUCCESS: backup_$STAMP.tar.gz" >> "$DEST/backup.log"

# Keep only the latest 7 backups
find "$DEST" -maxdepth 1 -type f -name 'backup_*.tar.gz' -printf '%T@ %p\n' |
    sort -rn |
    tail -n +$((KEEP + 1)) |
    cut -d' ' -f2- |
    while IFS= read -r file; do
        rm -f -- "$file"
    done

echo "Backup completed successfully: $DEST/backup_$STAMP.tar.gz"
