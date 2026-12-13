#!/usr/bin/env bash

# Exit if a command fails or an undefined variable is used 
set -e
set -u
set -o pipefail

# Set warming thresholds
DISK_THRESHOLD=80
MEMORY_THRESHOLD=80

# Define the report location
REPORT_DIR="$HOME/project/BashScript-Automation/reports"
REPORT_FILE="$REPORT_DIR/health_$(date +%Y-%m-%d_%H-%M-%S).txt"

# Create report directory
mkdir -p "$REPORT_DIR"

# Get disk usage for the root file system
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Get memory usage percentage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

# Start writing the report
{
	echo "SYSTEM HEALTH REPORT"
	echo "Date: $(date)"
	echo
	echo "Disk usage: ${DISK_USAGE}%"
	echo "Memory usage: ${MEMORY_USAGE}%"
	echo
	echo "Disk information:"
	free -m
	echo
	echo "Top processes:"
	ps aux --sort=-%mem | head -n 6
} > "$REPORT_FILE"

# Check disk usage
if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
	echo "WARNING: Disk usage is high!"
else
	echo "Disk usage is healthy."
fi

# Check memory usage
if [ "$MEMORY_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
	echo "WARNING: Memory usage is high!"
else
	echo "Memory usage is healthy"
fi

echo "Report saved to $REPORT_FILE"
