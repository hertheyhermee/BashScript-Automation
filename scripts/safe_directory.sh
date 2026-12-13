#!/usr/bin/env bash


# Exit if a command fails or a variable is undefined. Also make a pipeline fail if on of its commands fail
set -e
set -u
set -o pipefail

# Handle interruption
cleanup(){
	echo "Cleaning up temporary files..."
}

trap cleanup EXIT
trap 'echo "Script interrupted."; exit 130' INT
trap 'echo "Script terminated."; exit 143' TERM

# Read the directory name from the user
read -r -p "Enter a directory name: " DIRECTORY_NAME

# Reject empty input
if [ -z "$DIRECTORY_NAME" ]; then
	echo "Directory name cannot be empty."
	exit 1
fi

# Reject paths containing slashes
if [[ "$DIRECTORY_NAME" == */* ]]; then
	echo "Enter a directory name, not a path"
	exit 1
fi

# Reject special directory names
if [[ "$DIRECTORY_NAME" == "." || "$DIRECTORY_NAME" == ".." ]]; then
	echo "Error: Invalid directory name"
	exit 1
fi

# Define the safe parent directory
BASE_DIR="$HOME/project/BashScript-Automation"

# Build the final path
TARGET_DIR="$BASE_DIR/$DIRECTORY_NAME"

# Create the directory
mkdir -p "$TARGET_DIR"

echo "Directory created successfully."
