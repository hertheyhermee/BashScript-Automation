#!/usr/bin/env bash
read -p "Enter names: " names
for thing in $names; do
	echo "hello $thing"
done

