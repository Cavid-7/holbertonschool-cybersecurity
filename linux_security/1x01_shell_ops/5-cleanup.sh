#!/bin/bash
xargs -I {} bash -c 'if id "{}" &>/dev/null; then usermod -L "{}" && echo "User {} locked"; else echo "User {} not found"; fi' < "$1"
