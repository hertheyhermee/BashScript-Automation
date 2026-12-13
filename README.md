# Bash Automation Toolkit

## Project Overview

This project introduces Bash scripting for Linux automation.
It demonstrates directory management, system monitoring,
reusable functions, input validation, and defensive scripting.

## Project Goals

- Automate directory and file creation.
- Monitor disk and memory usage.
- Understand Bash variables and command substitution.
- Use functions and external function libraries.
- Validate user input.
- Handle script errors and interruptions.
- Follow professional repository practices.

## Scripts

### setup_project.sh
Creates a dated report directory and generates a
timestamped report containing system and user information.

### health_monitor.sh
Checks disk and memory usage, compares them against
configured thresholds, and saves a system health report.

### function_test.sh
Demonstrates how to source a function library and
reuse functions across scripts.

### safe_directory.sh
Accepts a directory name, validates the input,
and creates the directory inside the project folder.

## Function Library

The `lib/functions.sh` file contains reusable functions
for directory creation and file checking.

## How to Run

Make the scripts executable:

```bash
chmod +x scripts/*.sh
```

Run the setup script:

```bash
./scripts/setup_project.sh
```

Run the health monitor:

```bash
./scripts/health_monitor.sh
```

Run the function demonstration:

```bash
./scripts/function_test.sh
```

Run the safe directory script:

```bash
./scripts/safe_directory.sh
```

## Results

The scripts generate reports inside the `reports/`
directory and demonstrate basic Linux automation.

## Safety

Scripts use quoted variables, input validation,
and defensive Bash settings.

## Learning Outcomes

This project provides practical experience with Bash
scripting and foundational DevOps automation.

