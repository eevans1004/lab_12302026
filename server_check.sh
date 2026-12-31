#!/usr/bin/env bash

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$#" -ne 2 ]; then
    echo "whatchu talkin bout Willis?"
    echo "Usage: bash server_check.sh <server-name> <status-file>"
    exit 1
fi

server_name="$1"
status_file="$2"
report_dir="$ROOT_DIR/reports"

if [ ! -f "$status_file" ]; then
    echo "ERROR: Status file not found: $status_file"
    exit 1
fi

status="$(cat "$status_file")"

if [ "$status" = "running" ]; then
    message="HEALTHY"
else
    message="NEEDS ATTENTION"
fi

if [ ! -d "$report_dir" ]; then
    mkdir "$report_dir"
fi

report_file="$report_dir/${server_name}_report.txt"

printf 'Server: %s\n' "$server_name" > "$report_file"
printf 'Status: %s\n' "$status" >> "$report_file"
printf 'Result: %s\n' "$message" >> "$report_file"

printf 'Report saved to %s\n' "$report_file"
cat "$report_file"