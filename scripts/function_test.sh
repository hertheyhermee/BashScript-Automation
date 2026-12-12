#!/usr/bin/env bash

# Exit if a command failed or an undefined variable is used
set -e
set -u

# Load the reusable functions.
source "$HOME/project/BashScript-Automation/lib/functions.sh"

# Call the function.
create_directory "$HOME/BashScript-Automation/test-folder"

# Check a file.
check_file "$HOME/BashScript-Automation/README.md"
