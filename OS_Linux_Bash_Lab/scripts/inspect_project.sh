#!/usr/bin/env bash
set -euo pipefail
PROJECT_DIR="${1:-${HOME}/Project_Hub}"

if [[ ! -d "$PROJECT_DIR" ]]; then
  printf 'Project directory not found: %s\nRun scripts/setup_project.sh first.\n' "$PROJECT_DIR" >&2
  exit 1
fi

printf '%s\n' '--- Matching text (test) ---'
grep -nH -i 'test' "$PROJECT_DIR" --include='*.txt' || true
printf '\n%s\n' '--- First four lines ---'
head -n 4 "$PROJECT_DIR/Design/wireframes.txt"
printf '\n%s\n' '--- Last two lines ---'
tail -n 2 "$PROJECT_DIR/Design/wireframes.txt"
printf '\n%s\n' '--- Empty files ---'
find "$PROJECT_DIR" -type f -empty -print
printf '\n%s\n' '--- Largest file (bytes) ---'
find "$PROJECT_DIR" -type f -printf '%s %p\n' | sort -nr | head -n 1
printf '\n%s\n' '--- Filesystem usage ---'
df -hT
printf '\n%s\n' '--- Block devices (inspection only) ---'
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
printf '\n%s\n' '--- Current processes ---'
ps -ef | head -n 12
