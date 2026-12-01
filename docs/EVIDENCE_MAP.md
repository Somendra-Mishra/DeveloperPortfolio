# Evidence Map

Every claim in this repository points at a file you can open. This page maps each course
outcome to its deliverables, the evidence that proves they were done, and the commit that
introduced them.

**Student:** Somendra Mishra · `2601060088` · BCA (AI & DS), Section C
**Course:** CSE103 — Computer Fundamentals & Career Pathways
**Repository:** `https://github.com/Somendra-Mishra/DeveloperPortfolio`

---

## At a glance

| CO | Question | Folder | Primary evidence |
|---|---|---|---|
| CO1 | Q1 — Linux system documentation | [`Linux/`](../Linux/) | `system_profile.md`, `commands_output.txt`, `compat/` |
| CO2 | Q2 — Shell scripting and automation | [`ShellScripts/`](../ShellScripts/) | `sysinfo.sh`, `backup.sh`, captured outputs, `backup_demo.png` |
| CO3 | Q3 — Git, GitHub and REST APIs | [`API/`](../API/) | Live JSON responses, `jq` output, `analyze_api.py`, `api_summary.md` |
| CO4 | Q4 — Professional portfolio | [`Portfolio/`](../Portfolio/) + [`index.html`](../index.html) | `resume.pdf`, `learning_roadmap.md`, `demo_script.md`, live Pages site |

---

## CO1 — Linux system documentation

| Deliverable | File | What it proves |
|---|---|---|
| System specification | [`Linux/system_profile.md`](../Linux/system_profile.md) | Hardware and OS of the machine used, with each value traced to a command. |
| Raw command output | [`Linux/commands_output.txt`](../Linux/commands_output.txt) | The exact terminal output behind the profile, not a retyped summary. |
| Compatibility shims | [`Linux/compat/lscpu`](../Linux/compat/lscpu), [`free`](../Linux/compat/free), [`lsblk`](../Linux/compat/lsblk) | How `lscpu`, `free`, and `lsblk` behaviour was reproduced under Git Bash, with the method disclosed. |
| Environment note | [`Linux/README.md`](../Linux/README.md) | Why the shims exist and what each one does. |

**Lab evidence:** `Lab1_Q1.4.pdf` → 12 screenshots (`lab1_*`) in
[`Screenshots/`](../Screenshots/). Lab 1 Q1.5 and Q1.6 cover algorithms and control
structures and are included in [`Portfolio/lab_evidence/`](../Portfolio/lab_evidence/).

---

## CO2 — Shell scripting and automation

| Deliverable | File | What it proves |
|---|---|---|
| System health report | [`ShellScripts/sysinfo.sh`](../ShellScripts/sysinfo.sh) | Functions, conditionals, command substitution, and a PowerShell fallback for CPU data. |
| Backup automation | [`ShellScripts/backup.sh`](../ShellScripts/backup.sh) | Argument validation, `tar` archiving, timestamping, and append-only logging. |
| Captured report | [`ShellScripts/sysinfo_output.txt`](../ShellScripts/sysinfo_output.txt) | The script runs without errors and produces a complete report. |
| Captured backup runs | [`ShellScripts/backup_output.txt`](../ShellScripts/backup_output.txt) | Three cases: no argument, invalid folder, valid folder. |
| Live screenshot | [`Screenshots/backup_demo.png`](../Screenshots/backup_demo.png) | A real terminal window showing the success message. |
| Usage notes | [`ShellScripts/README.md`](../ShellScripts/README.md) | How to run both scripts and what each section does. |

**Executable bits:** both scripts are committed with mode `100755`; verify with
`git ls-files -s ShellScripts/`.

**Lab evidence:** Lab 2 Q2.1–Q2.6 → 28 screenshots (`lab2_*`).

---

## CO3 — Git, GitHub and REST APIs

| Deliverable | File | What it proves |
|---|---|---|
| GitHub API response | [`API/github_profile.json`](../API/github_profile.json) | A real `200 OK` response from `api.github.com`. |
| JSONPlaceholder response | [`API/sample_posts.json`](../API/sample_posts.json) | A real collection endpoint returning 100 records. |
| `jq` extraction | [`API/api_jq_output.txt`](../API/api_jq_output.txt) | Field selection, key renaming, and array length. |
| Python analysis | [`API/analyze_api.py`](../API/analyze_api.py) | The same values reproduced with the standard library only. |
| Python output | [`API/python_output.txt`](../API/python_output.txt) | Proof the script runs and agrees with `jq`. |
| Written answers | [`API/api_summary.md`](../API/api_summary.md) | REST explanation, status codes, and a line-by-line `jq` explanation. |
| Usage notes | [`API/README.md`](../API/README.md) | Reproduction commands for every file above. |

**Lab evidence:** Lab 3 Q3.1–Q3.6 → 41 screenshots (`lab3_*`), covering repository
creation, commits, pushes, Markdown, API work, and debugging.

---

## CO4 — Professional portfolio

| Deliverable | File | What it proves |
|---|---|---|
| Resume | [`Portfolio/resume.pdf`](../Portfolio/resume.pdf) | One-page ATS-friendly PDF, with editable source in `resume.html`. |
| Learning roadmap | [`Portfolio/learning_roadmap.md`](../Portfolio/learning_roadmap.md) | Self-assessment plus a six-semester plan with evidence per milestone. |
| Demo script | [`Portfolio/demo_script.md`](../Portfolio/demo_script.md) | Timed viva run sheet with commands and likely questions. |
| Portfolio website | [`index.html`](../index.html) | Responsive single-page site, served by GitHub Pages. |
| Live site | <https://somendra-mishra.github.io/DeveloperPortfolio> | The deployed result. |
| GitHub profile | <https://github.com/Somendra-Mishra> | Bio, profile README, and pinned repository. |
| LinkedIn profile | <https://www.linkedin.com/in/somendra-mishra-7b3799430> | Consistent headline, education, and project links. |
| Lab PDFs | [`Portfolio/lab_evidence/`](../Portfolio/lab_evidence/) | The 21 original lab documents, renamed and indexed. |
| GitHub profile screenshot | [`Screenshots/github_profile.png`](../Screenshots/github_profile.png) | The profile page as it renders, including the profile README and featured projects. |
| LinkedIn profile screenshot | [`Screenshots/linkedin_profile.png`](../Screenshots/linkedin_profile.png) | The signed-in profile page showing headline, education, location, and public URL. |
| Live site screenshot | [`Screenshots/github_pages_live.png`](../Screenshots/github_pages_live.png) | The deployed Pages site loaded from its public URL. |

**Lab evidence:** Lab 4 Q4.1–Q4.6 → 19 screenshots (`lab4_*`).

---

## Screenshot evidence

All screenshots embedded in the 21 lab PDFs were extracted into
[`Screenshots/`](../Screenshots/) and indexed in
[`Screenshots/manifest.csv`](../Screenshots/manifest.csv).

| Section | Lab | Questions | Unique images |
|---|---|---|---:|
| Linux | Lab 1 | Q1.4 | 12 |
| ShellScripts | Lab 2 | Q2.1–Q2.6 | 28 |
| API | Lab 3 | Q3.1–Q3.6 | 41 |
| Portfolio | Lab 4 | Q4.1–Q4.6 | 19 |
| **Total** | | **21 PDFs** | **100** |

Each file is named `labN_qN.N_pPAGE_imgNN.ext`, so the filename alone identifies the source
PDF page. Duplicate images across PDFs were stored once and recorded as duplicate rows in
the manifest. The full gallery is in [`Screenshots/README.md`](../Screenshots/README.md).

---

## Commit trail

Each deliverable has its own conventional commit, so the history reads as a build log.

| Commit | Scope |
|---|---|
| `chore: initialise DeveloperPortfolio structure and lab evidence` | Scaffold, `.gitignore`, 21 PDFs, lab index |
| `docs: add system profile and Linux command outputs` | CO1 documentation |
| `chore: mark Linux compatibility shims executable` | Executable bits for `compat/` |
| `feat: add sysinfo and backup automation scripts` | CO2 scripts |
| `docs: add sysinfo output and backup demo screenshot` | CO2 evidence |
| `data: add GitHub and JSONPlaceholder API responses and summary` | CO3 |
| `docs: add technical resume PDF` | CO4 resume |
| `docs: add personalised learning roadmap` | CO4 roadmap |
| `feat: add GitHub Pages portfolio website` | CO4 website |
| `docs: extract and index screenshots from all 21 lab PDFs` | Evidence extraction |
| `docs: polish README, evidence map and demo script` | Presentation |
| `docs: add GitHub profile screenshot` | CO4 profile evidence |
| `docs: scope profile evidence to GitHub` | Keep the published README free of broken links |

Verify the current history with:

```bash
git log --oneline --reverse
```

---

## Reproduction checklist

Run these from the repository root in Git Bash. Each should succeed without errors.

```bash
# CO1 — compatibility shims
./Linux/compat/lscpu
./Linux/compat/free
./Linux/compat/lsblk

# CO2 — scripts
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh ../API
./ShellScripts/backup.sh            # expected: usage message, exit 1
./ShellScripts/backup.sh /no/such   # expected: error message, exit 1

# CO3 — API analysis
python API/analyze_api.py
jq length API/sample_posts.json     # expected: 100

# CO4 — resume rebuild (optional)
chrome --headless=new --print-to-pdf=Portfolio/resume.pdf Portfolio/resume.html
```
