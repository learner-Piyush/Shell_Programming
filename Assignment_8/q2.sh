#!/usr/bin/env bash
# Calculate GCD using the Euclidean algorithm.
read -r -p "Enter two integers: " a b
if ! [[ "$a" =~ ^-?[0-9]+$ && "$b" =~ ^-?[0-9]+$ ]]; then
  echo "Invalid input. Enter two integers."
  exit 1
fi
(( a < 0 )) && a=$((-a))
(( b < 0 )) && b=$((-b))
while (( b != 0 )); do
  temp=$b
  b=$((a % b))
  a=$temp
done
echo "GCD = $a"
