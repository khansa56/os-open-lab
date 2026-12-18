#!/usr/bin/env bash
set -euo pipefail

pids=()
cleanup() {
  if ((${#pids[@]})); then
    kill "${pids[@]}" 2>/dev/null || true
    wait "${pids[@]}" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

sleep 600 &
pid1=$!
pids+=("$pid1")
nice -n 15 sleep 600 &
pid2=$!
pids+=("$pid2")

printf '%s\n' '--- Processes created by this script ---'
ps -o pid,pri,ni,cmd -p "$pid1","$pid2"

printf '\n%s\n' '--- Renice first process to 10 ---'
renice 10 -p "$pid1"
ps -o pid,pri,ni,cmd -p "$pid1","$pid2"
printf '\nCleanup will stop only these two sleep processes.\n'
