#!/usr/bin/env bash

# Create a directory if it does not exist
create_directory() {
	local directory="$1"

	if [ -d "$directory" ]; then
		echo "Directory already exits: $directory"
	else
		mkdir -p "$directory"
		echo "Directory created: $directory"
	fi
}

# Check whether a file exists
check_file() {
	local file="$1"

	if [ -f "$file" ]; then
		echo "File exists: $file"
		return 0
	else
		echo "File does not exist: $file"
		return 1
	fi
}
