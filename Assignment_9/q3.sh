#!/usr/bin/env bash
# Find the maximum and minimum elements of an array.

read -r -p "Enter the number of elements: " n
if ! [[ "$n" =~ ^[1-9][0-9]*$ ]] || (( n > 10000 )); then
    echo "Please enter a positive integer (maximum 10000)."
    exit 1
fi

declare -a arr
echo "Enter $n integer elements (space-separated):"
read -r -a arr
while (( ${#arr[@]} != n )); do
    echo "Please enter exactly $n elements:"
    read -r -a arr
done

for value in "${arr[@]}"; do
    if ! [[ "$value" =~ ^-?[0-9]+$ ]]; then
        echo "All elements must be integers."
        exit 1
    fi
done

min=${arr[0]}
max=${arr[0]}
for value in "${arr[@]}"; do
    (( value < min )) && min=$value
    (( value > max )) && max=$value
done

echo "Minimum element: $min"
echo "Maximum element: $max"