#!/bin/bash
SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$DEST/linux-$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$DEST"

if tar -czf "$ARCHIVE" -C "$HOME/assignment" linux; then
    echo "Backup saved: $ARCHIVE"
else
    echo "Error: backup failed"
    exit 1
fi
