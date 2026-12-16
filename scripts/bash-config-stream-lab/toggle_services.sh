#!/usr/bin/env bash

set -euo pipefail

CONFIG_FILE="/tmp/lab_bash_sed/services.conf"
BACKUP_FILE="${CONFIG_FILE}.bak"
TARGET_SERVICES=(ssh cron)

if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "Error: Configuration file $CONFIG_FILE not found." >&2
    exit 1
fi

for service in "${TARGET_SERVICES[@]}"; do
    sed -i.bak "s/^\(service_${service}=\)disabled$/\1enabled/" "$CONFIG_FILE"
done

echo "Updated services: ${TARGET_SERVICES[*]}"
