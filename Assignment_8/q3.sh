#!/usr/bin/env bash
# Display a left-aligned triangle of stars.
read -r -p "Enter number of lines: " n
if ! [[ "$n" =~ ^[0-9]+$ ]] || (( n < 1 )); then
  echo "Invalid input. Enter a positive integer."
  exit 1
fi
for ((i=1; i<=n; i++)); do
  printf '%*s\n' "$i" '' | tr ' ' '*'
done
