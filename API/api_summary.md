# API Interaction Summary

## What is a REST API?

A REST API is a way for two programs to communicate over HTTP using predictable URLs and standard methods such as GET, POST, PUT, and DELETE. The server exposes resources (for example, a GitHub user or a list of posts), and the client receives the result, usually as JSON. REST is stateless, so every request contains everything the server needs to answer it.

## HTTP status codes observed

| Status | Meaning | Where it appeared |
|---|---|---|
| `200 OK` | The request succeeded and the server returned the requested data. | Fetching the GitHub profile and the JSONPlaceholder posts. |
| `404 Not Found` | The server could not find the requested resource. | Used during error-handling practice for a missing endpoint or resource. |

## jq filter used

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

| Part | What it does |
|---|---|
| `{ ... }` | Builds a new JSON object from the selected fields. |
| `name:.name` | Copies the GitHub `name` field into an output field called `name`. |
| `repos:.public_repos` | Renames `public_repos` to the shorter key `repos`. |
| `followers:.followers` | Copies the follower count. |
| `joined:.created_at` | Renames the account creation timestamp to `joined`. |

The post count used a simpler filter:

```bash
jq length API/sample_posts.json
```

`length` returns the number of elements in the top-level JSON array, which was **100** posts.

## Observed output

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

The same values are reproduced by the standard-library Python script in [`analyze_api.py`](analyze_api.py).
