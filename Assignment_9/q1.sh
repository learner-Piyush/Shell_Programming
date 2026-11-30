#!/usr/bin/env bash
# Read and display the elements of an array.

read -r -p "Enter the number of elements: " n
if ! [[ "$n" =~ ^[1-9][0-9]*$ ]] || (( n > 10000 )); then
    echo "Please enter a positive integer (maximum 10000)."
    exit 1
fi

declare -a arr
echo "Enter $n elements (space-separated):"
read -r -a arr
while (( ${#arr[@]} != n )); do
    echo "Please enter exactly $n elements:"
    read -r -a arr
done

echo "Array elements:"
printf '%s ' "${arr[@]}"
echo