# Bash Script Automation

A small Bash practice project covering repeatable file and directory creation, system health checks, reusable functions, defensive scripting, and command-line input validation.

## Project structure

```text
BashScript-Automation/
├── docs/                 # Verification notes and task checklist
├── lib/
│   └── functions.sh      # Shared directory and file helpers
├── reports/              # Generated reports (created at runtime)
├── screenshots/          # Evidence from Linux VM script runs
├── scripts/              # Runnable Bash examples
└── test/                 # Generated demo files/directories
```

Paths are resolved from each script's own location, so the project does not need to live at a specific `$HOME/project/...` path.

## Requirements

- Bash 4+.
- Linux for `health_monitor.sh`; it uses `free` and GNU `ps --sort`.
- `df`, `free`, `ps`, `awk`, and standard shell utilities.
- `figlet` is optional and is only used if already installed.

The health-monitor screenshots were captured in a Linux VM. Other scripts can also be run on macOS with Bash, but the health monitor is intentionally Linux-specific.

## Scripts

| Script | Purpose |
|---|---|
| [`scripts/check.sh`](scripts/check.sh) | Creates `test/nested/example.sh` with `mkdir -p`, `touch`, and `echo`. Re-running it preserves the same directory/file and refreshes the example's contents. |
| [`scripts/setup_project.sh`](scripts/setup_project.sh) | Creates a dated report directory and a timestamp-named report containing the date, user, and home directory. |
| [`scripts/health_monitor.sh`](scripts/health_monitor.sh) | Captures root filesystem usage, memory usage, filesystem and memory summaries, and top memory-consuming processes; compares usage to 80% thresholds. |
| [`scripts/function_test.sh`](scripts/function_test.sh) | Sources the library and demonstrates its directory creation and file-check functions. |
| [`scripts/safe_directory.sh`](scripts/safe_directory.sh) | Prompts for a single directory name, validates the allowed characters, and creates it directly under the project directory. Handles interruption signals with traps. |
| [`scripts/read_input.sh`](scripts/read_input.sh) | Reads and validates a name, then prints each token with a timestamp. |
| [`scripts/first_bash_script.sh`](scripts/first_bash_script.sh) | Prints a welcome message and uses `figlet` only when it is available; it does not install packages or use `sudo`. |

### Shared functions

[`lib/functions.sh`](lib/functions.sh) defines:

- `create_directory <directory>` — creates a directory tree if needed and reports when it already exists.
- `check_file <file>` — prints whether a regular file exists and returns exit status `0` for found, `1` for missing, or `2` for invalid/missing arguments.

The functions use local variables and quote path arguments. `function_test.sh` locates and sources this library relative to itself.

## Run the scripts

From the project directory:

```bash
chmod +x scripts/*.sh
./scripts/check.sh
./scripts/setup_project.sh
./scripts/function_test.sh
./scripts/safe_directory.sh
./scripts/read_input.sh
./scripts/first_bash_script.sh
```

Run the health monitor on Linux:

```bash
./scripts/health_monitor.sh
status=$?
printf 'Health monitor exit status: %s\n' "$status"
```

The health monitor exits with:

- `0` when both disk and memory use are below their thresholds.
- `1` when either threshold is reached or exceeded.
- `2` when usage values cannot be determined.

Because a warning is reported via exit status `1`, a health-monitor invocation may be considered a failed command by automation even though the report was successfully generated. Reports are written under `reports/`; the setup script uses a date subdirectory and the health monitor writes a timestamped report.

## Safety and implementation notes

- Scripts use `set -Eeuo pipefail` to stop on command errors, unset variables, and failed pipeline components.
- Paths and expansions are quoted; script-relative paths keep execution independent of the current working directory.
- `safe_directory.sh` rejects empty values, path separators, whitespace, and other characters outside letters, numbers, `.`, `_`, and `-`. The name must begin with a letter or number.
- The health monitor uses Linux `free` and GNU `ps`; run it in a Linux environment such as the VM used for the evidence.
- The scripts generate files under this project (`reports/` and `test/`). Review and remove generated outputs manually if they are no longer needed.

## Screenshots and evidence

The screenshots below document executions from the Linux VM:

- [Timestamped project report](<screenshots/Screenshot 2026-12-12 at 17.07.42.png>)
- [Health monitor and generated report](<screenshots/Screenshot 2026-12-12 at 17.35.51.png>)
- [Reusable function library](<screenshots/Screenshot 2026-12-12 at 20.14.12.png>)
- [Sourcing and calling shared functions](<screenshots/Screenshot 2026-12-12 at 20.23.32.png>)
- [Directory input validation and cleanup trap](<screenshots/Screenshot 2026-12-12 at 21.34.41.png>)

The screenshots are execution evidence, not a substitute for re-running the current versions of the scripts.

## Completion checklist

- [x] Nested directory and file creation is repeatable and uses timestamps for generated reports.
- [x] System resource information is captured and compared with configurable-in-script thresholds; the result is available through the process exit code.
- [x] Functions use arguments and local variables, and an external function library is sourced by a consumer script.
- [x] Defensive shell options, input validation, and signal traps are in place.
- [x] Scripts, shared functions, documentation, and screenshots are organized in separate directories.
- [x] Screenshot evidence from script executions is included.

See [`docs/verification.md`](docs/verification.md) for a concise review and verification checklist.
