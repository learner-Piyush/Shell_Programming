#!/usr/bin/env bash
# Reverse the elements of an array.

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

echo "Reversed array:"
for (( i=n-1; i>=0; i-- )); do
    printf '%s ' "${arr[i]}"
done
echo