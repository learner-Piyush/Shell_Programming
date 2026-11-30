#!/usr/bin/env bash
# Calculate 1 - 2 + 3 - 4 + ... up to n.
read -r -p "Enter n: " n
if ! [[ "$n" =~ ^[0-9]+$ ]] || (( n < 1 )); then
  echo "Invalid input. Enter a positive integer."
  exit 1
fi
sum=0
for ((i=1; i<=n; i++)); do
  if (( i % 2 == 0 )); then sum=$((sum-i)); else sum=$((sum+i)); fi
done
echo "Summation = $sum"
