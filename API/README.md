# API Folder

Evidence for CSE103 Q3: fetching real data from public REST APIs and analysing the JSON.

| File | What it is |
|---|---|
| [`github_profile.json`](github_profile.json) | Live response from `https://api.github.com/users/Somendra-Mishra`. |
| [`sample_posts.json`](sample_posts.json) | 100 posts from `https://jsonplaceholder.typicode.com/posts`. |
| [`api_jq_output.txt`](api_jq_output.txt) | Output of the `jq` filters, captured in Git Bash. |
| [`analyze_api.py`](analyze_api.py) | Standard-library Python script that re-reads both JSON files and prints a summary. |
| [`python_output.txt`](python_output.txt) | Output of `python API/analyze_api.py`. |
| [`api_summary.md`](api_summary.md) | Written answers: what a REST API is, status codes observed, and how the `jq` filter works. |

## Reproduce

```bash
# 1. Fetch the raw responses
curl -s https://api.github.com/users/Somendra-Mishra -o API/github_profile.json
curl -s https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json

# 2. Extract fields with jq
{
  echo "=== jq GitHub profile fields ==="
  jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
    API/github_profile.json
  echo
  echo "=== JSONPlaceholder post count ==="
  jq length API/sample_posts.json
} > API/api_jq_output.txt

# 3. Re-check the same values in Python
python API/analyze_api.py | tee API/python_output.txt
```

## Results

```json
{
  "name": "Somendra Mishra",
  "repos": 10,
  "followers": 0,
  "joined": "2026-09-05T03:02:32Z"
}
```

```text
100
```

The `jq` filter builds a new object and renames keys (`public_repos` → `repos`,
`created_at` → `joined`). `jq length` returns the number of elements in the top-level
array. Both are explained in more detail in [`api_summary.md`](api_summary.md).

## Evidence

| Evidence | File |
|---|---|
| Lab 3 source PDFs | [`../Portfolio/lab_evidence/`](../Portfolio/lab_evidence/) |
| Lab 3 screenshots (Git workflow, Markdown, APIs) | [`../Screenshots/`](../Screenshots/) (`lab3_*`) |
