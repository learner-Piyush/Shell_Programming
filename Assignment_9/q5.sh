#!/usr/bin/env bash
# Binary search. The input array must be sorted in ascending order.

read -r -p "Enter the number of elements: " n
if ! [[ "$n" =~ ^[1-9][0-9]*$ ]] || (( n > 10000 )); then
    echo "Please enter a positive integer (maximum 10000)."
    exit 1
fi

declare -a arr
echo "Enter $n integers in ascending order (space-separated):"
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

for (( i=1; i<n; i++ )); do
    if (( arr[i] < arr[i-1] )); then
        echo "Error: array must be sorted in ascending order."
        exit 1
    fi
done

read -r -p "Enter the element to search: " key
if ! [[ "$key" =~ ^-?[0-9]+$ ]]; then
    echo "Search key must be an integer."
    exit 1
fi

low=0
high=$((n - 1))
found=-1
while (( low <= high )); do
    mid=$(((low + high) / 2))
    if (( arr[mid] == key )); then
        found=$mid
        break
    elif (( arr[mid] < key )); then
        low=$((mid + 1))
    else
        high=$((mid - 1))
    fi
done

if (( found >= 0 )); then
    echo "Element found at position $((found + 1))."
else
    echo "Element not found."
fi