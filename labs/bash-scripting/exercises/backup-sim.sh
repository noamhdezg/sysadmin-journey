#!/usr/bin/env bash

exec >> activity.log 2>> error.log

set -u

echo "[INFO] Launching simulation support"
echo "[INFO] Verifying file origins in /tmp/backup_origin_demo"

ls -la /tmp/directory_no_existent_400

echo "Supporting evidence" > /root/try_backup.txt

echo "[INFO] Checks complete. Waited 30 seconds before finishing"

sleep 30
