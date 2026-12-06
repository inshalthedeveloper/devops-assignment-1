#!/bin/bash
HOST_NAME=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "Hostname: $HOST_NAME"
echo "Date: $TODAY"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
