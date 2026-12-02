#!/usr/bin/env bash

set -Eeuo pipefail

HOSTNAME=$(hostname)
KERNEL=$(uname -r)
ARCHITECTURE=$(uname -m)
OPERATING_SYSTEM=$(
    if [ -r /etc/os-release ]; then
        . /etc/os-release
        printf '%s' "$PRETTY_NAME"
    else
        printf '%s' "Unknown"
    fi
)
UPTIME=$(uptime -p)
CURRENT_DATE=$(date)

printf '%s\n' "================================="
printf '%s\n' "         SYSTEM INFORMATION      "
printf '%s\n' "================================="
printf 'Hostname:       %s\n' "$HOSTNAME"
printf 'Operating System: %s\n' "$OPERATING_SYSTEM"
printf 'Kernel:         %s\n' "$KERNEL"
printf 'Architecture:   %s\n' "$ARCHITECTURE"
printf 'Uptime:         %s\n' "$UPTIME"
printf 'Current Date:   %s\n' "$CURRENT_DATE"
printf '%s\n' "================================="

exit 0
