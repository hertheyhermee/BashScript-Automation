#!/usr/bin/env bash

# take input from the user (single or multiple arguments)
read -r -a names -p "Enter your full name: "

# a for-in loop to output different arguments
for thing in "${names[@]}"; do
	#output the argument, concatenated with a string
	echo "hello $thing"
	printf "$(date +%d-%m-%Y_%H-%M-%S)\n"
done

