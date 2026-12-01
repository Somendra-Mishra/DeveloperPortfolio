# DeveloperPortfolio

**CSE103 capstone — a beginner developer ecosystem portfolio for Somendra Mishra.**
Linux documentation, Bash automation, Git and REST API work, and a professional career
layer, all in one public repository with evidence for every claim.

![Course](https://img.shields.io/badge/CSE103-Computer%20Fundamentals%20%26%20Career%20Pathways-0e7490?style=flat-square)
![Programme](https://img.shields.io/badge/BCA-AI%20%26%20DS%20%C2%B7%20Section%20C-4338ca?style=flat-square)
![Platform](https://img.shields.io/badge/Shell-Git%20Bash%20on%20Windows%2011-047857?style=flat-square)
![Status](https://img.shields.io/badge/Status-Complete-0e7490?style=flat-square)

**Live site:** <https://somendra-mishra.github.io/DeveloperPortfolio>
**GitHub:** [@Somendra-Mishra](https://github.com/Somendra-Mishra) ·
**LinkedIn:** [somendra-mishra-7b3799430](https://www.linkedin.com/in/somendra-mishra-7b3799430)

![The portfolio website running on GitHub Pages](Screenshots/github_pages_live.png)

---

## What this repository contains

| Course outcome | Folder | Deliverables |
|---|---|---|
| **CO1** — Linux system documentation | [`Linux/`](Linux/) | System profile, raw command output, and three labelled compatibility shims for Git Bash |
| **CO2** — Shell scripting and automation | [`ShellScripts/`](ShellScripts/) | `sysinfo.sh` and `backup.sh`, both executable, with captured output and a live screenshot |
| **CO3** — Git, GitHub and REST APIs | [`API/`](API/) | Live GitHub and JSONPlaceholder responses, `jq` extraction, a Python analyser, and written answers |
| **CO4** — Professional portfolio | [`Portfolio/`](Portfolio/) | One-page resume, six-semester roadmap, viva demo script, 21 lab PDFs, and a live website |

Supporting material:

| Folder | Purpose |
|---|---|
| [`Screenshots/`](Screenshots/) | Every screenshot from the 21 lab PDFs, extracted and indexed in [`manifest.csv`](Screenshots/manifest.csv) |
| [`docs/`](docs/) | [`EVIDENCE_MAP.md`](docs/EVIDENCE_MAP.md) — which file proves which outcome |
| [`index.html`](index.html) | The GitHub Pages site (plain HTML and CSS, no build step) |

## At a glance

| | |
|---|---|
| Lab PDFs preserved | 21 |
| Unique screenshots extracted | 100 |
| Bash scripts, tested | 2 |
| API endpoints analysed | 2 |
| Conventional commits | one per deliverable — see [commit trail](#commit-history) |
| Website dependencies | 0 |

---

## 1 · Linux system documentation

The system profile describes the machine the work was actually done on: an AMD Ryzen 5
7535U (6 cores / 12 threads), 14.8 GB of RAM, a 477 GB NVMe SSD, and Windows 11.

Git Bash on Windows ships the standard GNU tools but not `lscpu`, `free`, or `lsblk`. Rather
than invent numbers, `Linux/compat/` contains three small shims that query Windows CIM through
PowerShell and print output in the shape of the real tools. The method is disclosed in
[`Linux/README.md`](Linux/README.md) — nothing is presented as native Linux output when it
is not.

| File | Contents |
|---|---|
| [`system_profile.md`](Linux/system_profile.md) | Hardware and OS specification with the source command for each value |
| [`commands_output.txt`](Linux/commands_output.txt) | Raw terminal output |
| [`compat/`](Linux/compat/) | `lscpu`, `free`, `lsblk` shims |

<table>
<tr>
<td><img src="Screenshots/lab1_q1.4_p7_img01.png" alt="Linux terminal session" width="420"></td>
<td><img src="Screenshots/lab1_q1.4_p5_img01.png" alt="Linux file and permission commands" width="420"></td>
</tr>
<tr>
<td align="center"><em>Lab 1 — terminal session</em></td>
<td align="center"><em>Lab 1 — file and permission commands</em></td>
</tr>
</table>

## 2 · Bash automation

Two scripts, both committed with the executable bit set:

| Script | What it does |
|---|---|
| [`sysinfo.sh`](ShellScripts/sysinfo.sh) | Prints OS, kernel, uptime, CPU, memory, disk, and the top three processes by CPU |
| [`backup.sh`](ShellScripts/backup.sh) | Creates a timestamped `.tar.gz` archive and appends `SUCCESS` / `FAILED` to a log |

```bash
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh ../API
```

`backup.sh` validates its arguments before doing any work: no argument prints a usage line,
a missing folder prints an error, and both exit non-zero. The captured runs in
[`backup_output.txt`](ShellScripts/backup_output.txt) show all three cases.

![backup.sh success message in a live terminal](Screenshots/backup_demo.png)

<table>
<tr>
<td><img src="Screenshots/lab2_q2.1_p1_img01.png" alt="Linux command-line tools" width="420"></td>
<td><img src="Screenshots/lab2_q2.3_p1_img01.png" alt="Shell script execution" width="420"></td>
</tr>
<tr>
<td align="center"><em>Lab 2 — command-line tools</em></td>
<td align="center"><em>Lab 2 — shell script execution</em></td>
</tr>
</table>

## 3 · Git, GitHub and REST APIs

Two live endpoints were fetched with `curl`, reshaped with `jq`, and re-analysed with a
standard-library Python script so the numbers are reproducible two independent ways.

```json
{ "name": "Somendra Mishra", "repos": 10, "followers": 0, "joined": "2026-09-05T03:02:32Z" }
```

| File | Contents |
|---|---|
| [`github_profile.json`](API/github_profile.json) | Live `api.github.com` response |
| [`sample_posts.json`](API/sample_posts.json) | 100 posts from JSONPlaceholder |
| [`api_jq_output.txt`](API/api_jq_output.txt) | `jq` field selection, key renaming, and array length |
| [`analyze_api.py`](API/analyze_api.py) | Python summary of the same two files |
| [`api_summary.md`](API/api_summary.md) | REST explanation, status codes, and a line-by-line `jq` explanation |

<table>
<tr>
<td><img src="Screenshots/lab3_q3.5_p2_img01.jpeg" alt="curl and jq API analysis" width="420"></td>
<td><img src="Screenshots/lab3_q3.3_p5_img02.jpeg" alt="git push to GitHub" width="420"></td>
</tr>
<tr>
<td align="center"><em>Lab 3 — API analysis with curl and jq</em></td>
<td align="center"><em>Lab 3 — pushing to GitHub</em></td>
</tr>
</table>

## 4 · Professional portfolio

| Deliverable | File |
|---|---|
| One-page ATS-friendly resume | [`Portfolio/resume.pdf`](Portfolio/resume.pdf) (source: [`resume.html`](Portfolio/resume.html)) |
| Six-semester learning roadmap | [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md) |
| 8–10 minute viva run sheet | [`Portfolio/demo_script.md`](Portfolio/demo_script.md) |
| 21 original lab PDFs | [`Portfolio/lab_evidence/`](Portfolio/lab_evidence/) |
| Live website | <https://somendra-mishra.github.io/DeveloperPortfolio> |

<table>
<tr>
<td><img src="Screenshots/lab4_q4.2_p2_img01.jpeg" alt="Resume draft from Lab 4" width="420"></td>
<td><img src="Screenshots/lab4_q4.1_p2_img01.jpeg" alt="GitHub profile from Lab 4" width="420"></td>
</tr>
<tr>
<td align="center"><em>Lab 4 — resume draft</em></td>
<td align="center"><em>Lab 4 — GitHub profile</em></td>
</tr>
</table>

---

## Profiles

Both profiles carry the same headline, education, and project links, so the story is
consistent wherever a recruiter looks.

<table>
<tr>
<td><img src="Screenshots/github_profile.png" alt="GitHub profile page" width="430"></td>
<td><img src="Screenshots/linkedin_profile.png" alt="LinkedIn profile page" width="430"></td>
</tr>
<tr>
<td align="center"><em>GitHub — profile README and featured projects</em></td>
<td align="center"><em>LinkedIn — headline, education, and public profile URL</em></td>
</tr>
</table>

## Screenshot evidence

All 21 lab PDFs are preserved in [`Portfolio/lab_evidence/`](Portfolio/lab_evidence/), and
every image embedded in them was extracted into [`Screenshots/`](Screenshots/) — 100 unique
images after de-duplication, plus 79 duplicate records in the manifest.

| Section | Lab | Questions | Unique images |
|---|---|---|---:|
| Linux | Lab 1 | Q1.4 | 12 |
| ShellScripts | Lab 2 | Q2.1–Q2.6 | 28 |
| API | Lab 3 | Q3.1–Q3.6 | 41 |
| Portfolio | Lab 4 | Q4.1–Q4.6 | 19 |
| **Total** | | **21 PDFs** | **100** |

Files are named `labN_qN.N_pPAGE_imgNN.ext`, so the filename alone identifies the source PDF
page. Browse the full gallery in [`Screenshots/README.md`](Screenshots/README.md), or read the
manifest directly:

```bash
column -s, -t < Screenshots/manifest.csv | head -20
```

---

## Reproduce everything

Run from the repository root in Git Bash. Each command should succeed without errors.

```bash
# CO1 — compatibility shims
./Linux/compat/lscpu
./Linux/compat/free
./Linux/compat/lsblk

# CO2 — scripts
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh ../API
./ShellScripts/backup.sh              # expected: usage message, exit 1
./ShellScripts/backup.sh /no/such     # expected: error message, exit 1

# CO3 — API analysis
python API/analyze_api.py
jq length API/sample_posts.json       # expected: 100

# CO4 — rebuild the resume (optional)
chrome --headless=new --print-to-pdf=Portfolio/resume.pdf Portfolio/resume.html
```

## Live demo checklist

- [x] Git Bash open with `git log --oneline --reverse`
- [x] GitHub repository page: <https://github.com/Somendra-Mishra/DeveloperPortfolio>
- [x] GitHub profile: <https://github.com/Somendra-Mishra>
- [x] LinkedIn profile: <https://www.linkedin.com/in/somendra-mishra-7b3799430>
- [x] GitHub Pages site: <https://somendra-mishra.github.io/DeveloperPortfolio>
- [x] `Screenshots/backup_demo.png` visible for the script demo

The full run sheet, including commands to type and likely questions, is in
[`Portfolio/demo_script.md`](Portfolio/demo_script.md).

---

## Commit history

One conventional commit per deliverable, so the history reads as a build log:

| # | Commit |
|---|---|
| 1 | `chore: initialise DeveloperPortfolio structure and lab evidence` |
| 2 | `docs: add system profile and Linux command outputs` |
| 3 | `chore: mark Linux compatibility shims executable` |
| 4 | `feat: add sysinfo and backup automation scripts` |
| 5 | `docs: add sysinfo output and backup demo screenshot` |
| 6 | `data: add GitHub and JSONPlaceholder API responses and summary` |
| 7 | `docs: add technical resume PDF` |
| 8 | `docs: add personalised learning roadmap` |
| 9 | `feat: add GitHub Pages portfolio website` |
| 10 | `docs: extract and index screenshots from all 21 lab PDFs` |
| 11 | `docs: polish README, evidence map and demo script` |
| 12 | `docs: add GitHub profile screenshot` |
| 13 | `docs: scope profile evidence to GitHub` |
| 14 | `docs: update commit trail to match history` |
| 15 | `docs: add LinkedIn profile screenshot` |

Later `docs:` commits add profile evidence and adjust wording; the live list is authoritative.

```bash
git log --oneline --reverse
```

---

## Author

**Somendra Mishra** · Roll No. `2601060088`
BCA (Artificial Intelligence & Data Science), Section C
K.R. Mangalam University, Gurugram, Haryana · Batch 2026–29

- GitHub: <https://github.com/Somendra-Mishra>
- LinkedIn: <https://www.linkedin.com/in/somendra-mishra-7b3799430>
- Email: <somendram683@gmail.com>

This repository is individual work completed for CSE103. The lab PDFs in
[`Portfolio/lab_evidence/`](Portfolio/lab_evidence/) are my own submissions and are included
as supporting evidence, not as third-party material.
