#!/usr/bin/env bash

set -euo pipefail

shopt -s nullglob

files=(*.log)

if (( ${#files[@]} == 0 )); then
        echo "No .log files found"
        exit 0
fi

echo "Line Count"

for f in "${files[@]}"; do
        wc -l -- "$f"
done
