#!/usr/bin/env bash

# Exit if a command fails or an undefined variable is used
set -e
set -u

# Store the project report directory
REPORT_DIR="$HOME/project/BashScript-Automation/reports"

# Get current date
CURRENT_DATE=$(date +%F)

# Create a directory for today's report
DAILY_DIR="$REPORT_DIR/$CURRENT_DATE"

# Create the directory safely
mkdir -p $DAILY_DIR

# Create a timestamp for the report file name
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)

# Define the report file
REPORT_FILE="$DAILY_DIR/report_$TIMESTAMP.txt"

# Write information into the file
echo "Bash Automation Project" > "$REPORT_FILE"
echo "Generated on: $(date)" >> "$REPORT_FILE"
echo "User: $USER" >> "$REPORT_FILE"
echo "Home directory: $HOME" >> "$REPORT_FILE"

# Display the result
echo "Report created successfully"
echo "Location: $REPORT_FILE"
