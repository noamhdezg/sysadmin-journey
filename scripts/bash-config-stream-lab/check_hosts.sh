#!/usr/bin/env bash

set -euo pipefail

INPUT_FILE="hosts_input.txt"
REACHABLE_LOG="reachable.log"
ERRORS_LOG="errors.log"

if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Error: Input file $INPUT_FILE not found." >&2
    exit 1
fi

while IFS= read -r host || [[ -n "$host" ]]; do
    ping -c 1 "$host" || true
done < "$INPUT_FILE" > "$REACHABLE_LOG" 2> "$ERRORS_LOG"
