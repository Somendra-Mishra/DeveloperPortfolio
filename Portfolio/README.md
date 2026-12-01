# Portfolio Folder

The professional layer of the capstone: who I am, what I can do, and where I am going.

| File | Purpose |
|---|---|
| [`resume.pdf`](resume.pdf) | One-page ATS-friendly resume, generated from `resume.html`. |
| [`resume.html`](resume.html) | Editable source for the resume. |
| [`learning_roadmap.md`](learning_roadmap.md) | Personal six-semester plan toward Data Science & AI/ML. |
| [`demo_script.md`](demo_script.md) | 8–10 minute viva run sheet with commands and talking points. |
| [`lab_evidence/`](lab_evidence/) | The 21 original CSE103 lab PDFs, renamed for traceability. |

## Resume

`resume.pdf` is a single A4 page with a profile statement, education, a skills table, two
projects, certifications, and additional information. It is generated from `resume.html`
with headless Chrome:

```bash
chrome --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf=Portfolio/resume.pdf \
  file:///C:/Users/somen/DeveloperPortfolio/Portfolio/resume.html
```

The design is deliberately plain: one column, no tables used for layout, no images, and
standard section headings, so an applicant tracking system can parse it.

## Learning roadmap

The roadmap is written for my own situation rather than copied from a template. It starts
with an honest self-assessment of six skills, then sets one milestone per semester:

| Semester | Theme |
|---|---|
| 1 | Foundations — Linux, Bash, Git, APIs, documentation |
| 2 | Programming depth — data structures, databases, SQL, web basics |
| 3 | Data science — NumPy, Pandas, statistics, visualisation |
| 4 | Machine learning — supervised and unsupervised learning, evaluation |
| 5 | Specialisation — deep learning basics, deployment, internship |
| 6 | Capstone and career launch |

Each milestone names the evidence it should leave behind — a repository, a notebook, a
certificate, or a deployed demo — and there is a review cadence at the end of the file.

## Demo script

[`demo_script.md`](demo_script.md) is a timed run sheet for the viva: which tabs to open,
which commands to type, what to say at each stage, and a short table of likely questions
with answers.

## Lab evidence

[`lab_evidence/`](lab_evidence/) holds the 21 original CSE103 PDFs with clean
`LabN_Qn.pdf` names, plus [`INDEX.md`](lab_evidence/INDEX.md) mapping each file to its
topic. Screenshots extracted from those PDFs live in
[`../Screenshots/`](../Screenshots/) and are indexed in
[`../Screenshots/manifest.csv`](../Screenshots/manifest.csv).
