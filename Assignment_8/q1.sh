#!/usr/bin/env bash
# Find the factorial of a non-negative integer.
read -r -p "Enter a non-negative integer: " n
if ! [[ "$n" =~ ^[0-9]+$ ]]; then
  echo "Invalid input. Enter a non-negative integer."
  exit 1
fi
result=1
for ((i=2; i<=n; i++)); do
  result=$((result * i))
done
echo "Factorial of $n = $result"
