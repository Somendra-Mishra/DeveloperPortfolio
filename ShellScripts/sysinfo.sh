#!/usr/bin/env bash
# Author: Somendra Mishra | 2601060088
# sysinfo.sh - formatted system information report for the DeveloperPortfolio capstone.
# Git Bash does not provide lscpu/free or CPU-aware ps, so the documented
# compatibility shims in Linux/compat/ and PowerShell are used for those values.

set -u

STUDENT_NAME="Somendra Mishra"
ROLL_NUMBER="2601060088"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
export PATH="$REPO_ROOT/Linux/compat:$PATH"

print_rule() {
  printf '%s\n' "------------------------------------------------------------"
}

print_rule
printf 'System Information Report\n'
printf 'Name: %s | Roll No: %s | Date: %s\n' \
  "$STUDENT_NAME" "$ROLL_NUMBER" "$(date '+%Y-%m-%d %H:%M:%S')"
print_rule

printf '\nCPU\n'
if command -v lscpu >/dev/null 2>&1; then
  lscpu | sed -n '1,3p'
else
  powershell.exe -NoProfile -Command "Get-CimInstance Win32_Processor | ForEach-Object { 'Model name: ' + \$_.Name.Trim(); 'CPU(s): ' + \$_.NumberOfLogicalProcessors; 'Core(s) per socket: ' + \$_.NumberOfCores }"
fi

printf '\nMEMORY\n'
if command -v free >/dev/null 2>&1; then
  free -h | awk 'NR == 1 || $1 == "Mem:"'
else
  powershell.exe -NoProfile -Command "\$o = Get-CimInstance Win32_OperatingSystem; \$total = [math]::Round(\$o.TotalVisibleMemorySize / 1MB, 1); \$free = [math]::Round(\$o.FreePhysicalMemory / 1MB, 1); \$used = [math]::Round(\$total - \$free, 1); '              total        used        free'; ('Mem:      {0,10} GB {1,10} GB {2,10} GB' -f \$total, \$used, \$free)"
fi

printf '\nTOP 3 PROCESSES BY CPU\n'
printf '%-28s %10s %12s\n' "Process" "CPU(s)" "Memory(MB)"
powershell.exe -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 | ForEach-Object { '{0,-28} {1,10:N2} {2,12:N1}' -f \$_.ProcessName, \$_.CPU, (\$_.WorkingSet / 1MB) }"

printf '\n'
print_rule
printf 'Report generated successfully.\n'
print_rule
