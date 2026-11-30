#!/usr/bin/env bash
# Display descending-width rows containing 1 through the row number.
read -r -p "Enter number of lines: " n
if ! [[ "$n" =~ ^[0-9]+$ ]] || (( n < 1 )); then
  echo "Invalid input. Enter a positive integer."
  exit 1
fi
for ((i=n; i>=1; i--)); do
  for ((j=1; j<=i; j++)); do printf '%s' "$j"; done
  printf '\n'
done
