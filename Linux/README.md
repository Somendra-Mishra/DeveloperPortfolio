# Linux Folder

## Environment note

This capstone was completed on Windows using **Git Bash (MINGW64)**. Git Bash provides the standard GNU tools used in this folder (`awk`, `ps`, `tar`, `curl`, `jq`, `uname`, `df`) but does not ship `lscpu`, `free`, or `lsblk`.

To keep the required command names usable, `Linux/compat/` contains three small, clearly labelled shims:

| Shim | What it does |
|---|---|
| `compat/lscpu` | Reads the CPU model, core count, and logical processor count from Windows CIM. |
| `compat/free` | Reads total, used, and available memory from Windows CIM and prints a `free -h`-style table. |
| `compat/lsblk` | Reads physical disk name, media type, and size from Windows CIM. |

The shims are transparent wrappers around `powershell.exe -NoProfile -Command ...`; they do **not** fabricate values. The raw output is captured in `commands_output.txt`, and the summarised specification is in `system_profile.md`.
