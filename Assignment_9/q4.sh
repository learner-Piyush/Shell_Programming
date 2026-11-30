#!/usr/bin/env bash
# Linear search in an array.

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

read -r -p "Enter the element to search: " key
found=-1
for (( i=0; i<n; i++ )); do
    if [[ "${arr[i]}" == "$key" ]]; then
        found=$i
        break
    fi
done

if (( found >= 0 )); then
    echo "Element found at position $((found + 1))."
else
    echo "Element not found."
fi