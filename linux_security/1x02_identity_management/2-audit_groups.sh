#!/bin/bash
for user in $(awk -F: '$3 >= 1000 {print $1}' "$1"); do
for group in $(id -nG "$user" 2>/dev/null); do
if [[ "$group" == "disk" || "$group" == "docker" || "$group" == "shadow" ]]; then
echo "$user:$group"
fi
done
done
