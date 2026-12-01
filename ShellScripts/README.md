# Shell Scripts

Two Bash scripts for CSE103 Q2, both written and tested in Git Bash on Windows 11.

| Script | Purpose | Usage |
|---|---|---|
| [`sysinfo.sh`](sysinfo.sh) | Prints a system health report: OS, kernel, uptime, CPU, memory, disk, and the top CPU processes. | `./sysinfo.sh` |
| [`backup.sh`](backup.sh) | Creates a timestamped `.tar.gz` archive of a folder and appends a line to a log file. | `./backup.sh <folder>` |

Both files are committed with the executable bit set, so they run directly without `bash` in front:

```bash
cd ShellScripts
./sysinfo.sh
./backup.sh ../Linux
```

## What `sysinfo.sh` does

1. Defines small helper functions for section headers and value checks.
2. Reads OS, kernel, hostname, uptime, CPU, memory, and disk information.
3. Falls back to PowerShell CIM queries for values that Git Bash cannot read directly
   (`lscpu`, `free`, `lsblk`, and a CPU-aware process list).
4. Prints a fixed-width report and exits with status `0`.

Sample output: [`sysinfo_output.txt`](sysinfo_output.txt).

## What `backup.sh` does

1. Validates that exactly one argument was supplied and that it is a directory.
2. Creates `~/DeveloperPortfolio_Backups` if it does not exist.
3. Builds a timestamped archive name, for example `backup_2026-12-01_18-42-10.tar.gz`.
4. Archives the folder with `tar -czf`, preserving the folder name inside the archive.
5. Prints the archive path and size, and appends a `SUCCESS` or `FAILED` line to `backup.log`.

Error handling covers the two realistic failure modes: wrong argument count and a missing folder.
A failed `tar` also writes a `FAILED` log line and exits non-zero.

## Evidence

| Evidence | File |
|---|---|
| Live terminal screenshot of a successful backup | [`../Screenshots/backup_demo.png`](../Screenshots/backup_demo.png) |
| Captured `sysinfo.sh` output | [`sysinfo_output.txt`](sysinfo_output.txt) |
| Captured `backup.sh` run | [`backup_output.txt`](backup_output.txt) |
| Lab 2 source PDFs | [`../Portfolio/lab_evidence/`](../Portfolio/lab_evidence/) |
| Lab 2 screenshots | [`../Screenshots/`](../Screenshots/) (`lab2_*`) |
