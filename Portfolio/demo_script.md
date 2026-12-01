# Demo Script — CSE103 Capstone Viva

**Presenter:** Somendra Mishra · Roll No. `2601060088`
**Project:** `DeveloperPortfolio`
**Target length:** 8–10 minutes

This script is a run sheet, not a speech to read word for word. Each section lists what to
open, what to type, and the point to make. Times are cumulative.

---

## Before you start (2 minutes before the viva)

Open these five tabs and leave them in this order:

1. Git Bash at `~/DeveloperPortfolio`, scrolled to a clean prompt.
2. `https://github.com/Somendra-Mishra/DeveloperPortfolio`
3. `https://github.com/Somendra-Mishra`
4. `https://www.linkedin.com/in/somendra-mishra-7b3799430`
5. `https://somendra-mishra.github.io/DeveloperPortfolio`

Check that the terminal font is large enough to read from the back of the room, and that
the Pages site has finished deploying (`Actions` tab shows a green tick).

---

## 0:00 – 0:45 · Introduction

**Show:** the GitHub repository page, scrolled to the top of the README.

**Say:**

> This is my CSE103 capstone, `DeveloperPortfolio`. It is a single public repository with
> four parts that match the four course outcomes: Linux system documentation, Bash
> automation, Git and API work, and a professional portfolio layer. Everything here was
> built and tested on my own machine, and every claim in the README links to a file or a
> screenshot that proves it.

**Point out:** the four folder links in the README table — `Linux/`, `ShellScripts/`,
`API/`, `Portfolio/`.

---

## 0:45 – 2:15 · Profiles (CO4)

**Show:** GitHub profile tab.

**Say:**

> My GitHub profile has a bio, a location, and a profile README that links to this capstone
> and to my lab repository. The profile README is its own repository,
> `Somendra-Mishra/Somendra-Mishra`, which GitHub renders on my profile page.

**Show:** LinkedIn tab.

**Say:**

> My LinkedIn has the same headline, education, and project links, so a recruiter sees a
> consistent story on both platforms.

**Point out:** the pinned `DeveloperPortfolio` repository and the profile README's
"Featured Projects" section.

---

## 2:15 – 4:00 · Linux documentation (CO1)

**Show:** terminal. Run:

```bash
cd ~/DeveloperPortfolio/Linux
cat system_profile.md
```

**Say:**

> The first deliverable is a system profile of the machine I actually used: an AMD Ryzen 5
> 7535U with 6 cores and 12 threads, 14.8 GB of RAM, and a 477 GB NVMe SSD running Windows 11.
> I captured the raw command output in `commands_output.txt` so the numbers can be checked
> rather than trusted.

**Show:** run one live command, for example:

```bash
./compat/lscpu | head -8
df -h | head -4
```

**Say:**

> Git Bash on Windows does not ship `lscpu`, `free`, or `lsblk`, so I wrote three small shims
> in `compat/`. They call Windows CIM through PowerShell and print output in the same shape as
> the real Linux tools. They are labelled as shims in the README — I did not pretend they were
> native Linux utilities.

---

## 4:00 – 5:45 · Bash automation (CO2)

**Show:** terminal. Run:

```bash
cd ~/DeveloperPortfolio/ShellScripts
./sysinfo.sh
```

**Say:**

> `sysinfo.sh` prints OS, kernel, uptime, CPU, memory, disk, and the top three processes by CPU.
> Git Bash's `ps` has no CPU column, so the process section uses PowerShell's `Get-Process`.

**Show:** run the backup script with a deliberate error first:

```bash
./backup.sh
./backup.sh /no/such/folder
```

**Say:**

> `backup.sh` validates its arguments before doing any work. No argument gives a usage message;
> a missing folder gives a clear error. Both exit non-zero.

**Show:** the successful run:

```bash
./backup.sh ../API
ls -lh ~/DeveloperPortfolio_Backups | tail -3
tail -2 ~/DeveloperPortfolio_Backups/backup.log
```

**Say:**

> A successful run creates a timestamped `.tar.gz` archive, prints its path and size, and
> appends a `SUCCESS` line to `backup.log`. A failed run appends `FAILED` instead, so the log
> is an audit trail rather than a success-only record.

**Point out:** `Screenshots/backup_demo.png` shows the same success message captured live.

---

## 5:45 – 7:00 · API work (CO3)

**Show:** `API/api_summary.md`, then the terminal:

```bash
cd ~/DeveloperPortfolio
jq '{name:.name, repos:.public_repos, followers:.followers}' API/github_profile.json
jq length API/sample_posts.json
python API/analyze_api.py
```

**Say:**

> I fetched two live endpoints with `curl`: my GitHub profile and the JSONPlaceholder posts
> collection. I used `jq` to reshape the GitHub response — building a new object and renaming
> keys — and `jq length` to count the posts. Then I wrote a standard-library Python script that
> reads the same two files and prints the same values, so the numbers are reproducible two
> different ways.

**Point out:** `API/api_summary.md` explains what a REST API is, the status codes observed,
and what each part of the `jq` filter does.

---

## 7:00 – 8:15 · Resume and roadmap (CO4)

**Show:** `Portfolio/resume.pdf`.

**Say:**

> The resume is a one-page, ATS-friendly PDF generated from `resume.html` with headless Chrome.
> It has a profile statement, education, a skills table, the two strongest projects, and
> certifications. It is one page by design — a first-semester student does not need two.

**Show:** `Portfolio/learning_roadmap.md`.

**Say:**

> The roadmap is my own, not a generic template. It starts with an honest self-assessment of
> six skills, then sets a semester-by-semester plan through the Data Science and AI/ML track,
> with a named evidence artefact for each milestone and a specific certification target —
> the Google Data Analytics certificate before the end of Semester 2.

---

## 8:15 – 9:15 · Portfolio website (CO4)

**Show:** the live Pages site: `https://somendra-mishra.github.io/DeveloperPortfolio`.

**Say:**

> The site is served by GitHub Pages from the `main` branch. It is plain HTML and CSS with no
> build step, so it cannot break because of a dependency update. It has a hero section, an
> about section, skills grouped by category, four project cards, the six-semester roadmap, and
> contact links. It is responsive down to phone width and includes a skip link and reduced-motion
> support.

**Show:** narrow the browser window to demonstrate the responsive layout.

**Point out:** the "Live site" link inside the project card points back to this same URL.

---

## 9:15 – 10:00 · Conclusion

**Show:** terminal:

```bash
git log --oneline
git status
```

**Say:**

> The repository has a conventional-commit history, one commit per deliverable, and a clean
> working tree. All four course outcomes are covered by files that can be opened and verified:
> the Linux profile and command output, two tested Bash scripts, live API responses with two
> independent analyses, and a complete professional layer with resume, roadmap, profiles, and
> a live website. The evidence from all 21 lab PDFs is indexed in `Screenshots/manifest.csv`.

**Close:**

> Thank you. I am happy to take questions, or to re-run any script live.

---

## Likely questions and short answers

| Question | Answer |
|---|---|
| Why Git Bash instead of a Linux VM? | The assignment allows any Unix-like shell; Git Bash provides the required GNU tools on my Windows laptop without a second operating system. The three missing utilities are handled by labelled shims. |
| Why `set -u` and not `set -e` in `backup.sh`? | `set -u` catches unset variables. `set -e` is avoided so the script can report its own error message and write a `FAILED` log line instead of exiting silently. |
| Why a Python script when `jq` already works? | It proves the JSON is readable by a second tool and makes the summary reproducible without shell quoting. |
| Why not a framework for the website? | A static page has no build step, no dependencies, and no failure mode. The content is the point, not the tooling. |
| What would you do differently? | Add automated tests for the scripts with `bats`, and generate the screenshot gallery from the manifest instead of committing a generated Markdown file. |
