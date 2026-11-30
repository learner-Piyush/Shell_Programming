#!/usr/bin/env bash
# Concatenate two strings and display the resulting string and its length.

read -r -p "Enter the first string: " str1
read -r -p "Enter the second string: " str2

result="${str1}${str2}"
echo "Concatenated string: $result"
echo "Length of resultant string: ${#result}"