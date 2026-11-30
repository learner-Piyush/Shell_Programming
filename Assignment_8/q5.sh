#!/usr/bin/env bash
# Calculate 1*c + 2*c + ... + n*c.
read -r -p "Enter n and c: " n c
if ! [[ "$n" =~ ^[0-9]+$ && "$c" =~ ^-?[0-9]+$ ]] || (( n < 1 )); then
  echo "Invalid input. n must be positive and c must be an integer."
  exit 1
fi
sum=0
for ((i=1; i<=n; i++)); do
  sum=$((sum + i*c))
done
echo "Summation = $sum"
