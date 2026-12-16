#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' "$(date '+%Y-%m-%d %H:%M:%S %Z')" >> /var/log/date-service/date.log
