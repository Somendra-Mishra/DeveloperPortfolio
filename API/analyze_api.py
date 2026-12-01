#!/usr/bin/env python3
"""Summarise the GitHub profile and JSONPlaceholder responses saved in this folder.

Author: Somendra Mishra | 2601060088
Run: python API/analyze_api.py
"""

from __future__ import annotations

import json
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent


def load_json(filename: str):
    with (BASE_DIR / filename).open(encoding="utf-8") as handle:
        return json.load(handle)


def main() -> None:
    profile = load_json("github_profile.json")
    posts = load_json("sample_posts.json")

    print("GitHub profile summary")
    print(f"Name: {profile.get('name')}")
    print(f"Public repositories: {profile.get('public_repos')}")
    print(f"Followers: {profile.get('followers')}")
    print(f"Joined: {profile.get('created_at')}")
    print()
    print("JSONPlaceholder summary")
    print(f"Number of posts: {len(posts)}")
    if posts:
        first = posts[0]
        print(f"First post id: {first.get('id')}")
        print(f"First post title: {first.get('title')}")


if __name__ == "__main__":
    main()
