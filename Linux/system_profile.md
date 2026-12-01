# System Profile

**Student:** Somendra Mishra  
**Roll number:** 2601060088  
**Programme:** BCA (AI & DS), Section C  
**Course:** CSE103 — Computer Fundamentals & Career Pathways  
**Environment:** Git Bash (MINGW64) on Windows 11

## Workstation specification

| Component | Specification |
|---|---|
| CPU model name | AMD Ryzen 5 7535U with Radeon Graphics |
| CPU cores | 6 physical cores, 12 logical processors |
| Total RAM | 14.8 GB |
| Available RAM | 6.2 GB (measured at capture time) |
| Primary storage size | 477 GB |
| Primary storage type | SSD (NVMe, KIOXIA KBG6AZNT512G) |
| Operating system | Microsoft Windows 11 Home Single Language |
| Kernel version | 10.0.26300 (Git Bash reports `MINGW64_NT-10.0-26300`) |
| Architecture | x86_64 |

> **Environment note:** `lscpu`, `free`, and `lsblk` are not bundled with Git Bash. The commands in `Linux/compat/` are documented shims that query the same values through Windows CIM/PowerShell. The raw command output is captured in [`commands_output.txt`](commands_output.txt), and the shim design is explained in [`README.md`](README.md).

## Binary Number Representation

### Decimal 75 to binary

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top gives:

```text
75₁₀ = 1001011₂
```

Verification:

```text
1×64 + 0×32 + 0×16 + 1×8 + 0×4 + 1×2 + 1×1
= 64 + 8 + 2 + 1
= 75₁₀
```

### Binary 110101 to decimal

Using the positional weight method:

| Position | Weight | Bit | Contribution |
|---|---:|---:|---:|
| 5 | 32 | 1 | 32 |
| 4 | 16 | 1 | 16 |
| 3 | 8 | 0 | 0 |
| 2 | 4 | 1 | 4 |
| 1 | 2 | 0 | 0 |
| 0 | 1 | 1 | 1 |

```text
110101₂ = 32 + 16 + 0 + 4 + 0 + 1
        = 53₁₀
```

### Why computers use binary internally

Computers use binary internally because digital circuits have two stable voltage states (on and off), which map directly to the digits 1 and 0 and can be stored, switched, and transmitted reliably.
