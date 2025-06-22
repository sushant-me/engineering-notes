#!/usr/bin/env python3
"""Audit a GitHub user's contribution calendar and report the days with zero
contributions - i.e. the grey squares on the profile graph.

Usage:
    python3 gh_contrib_audit.py [login]
    python3 gh_contrib_audit.py sushant-me

Requires an authenticated `gh` CLI (any token that can read the user).
"""
import json
import subprocess
import sys

QUERY_VIEWER = """
{ viewer { login contributionsCollection { contributionCalendar {
    totalContributions
    weeks { contributionDays { date contributionCount } } } } } }
"""

QUERY_USER = """
query($login: String!) {
  user(login: $login) { login contributionsCollection { contributionCalendar {
    totalContributions
    weeks { contributionDays { date contributionCount } } } } }
}
"""


def gql(query, **variables):
    cmd = ["gh", "api", "graphql", "-f", f"query={query}"]
    for key, value in variables.items():
        cmd += ["-f", f"{key}={value}"]
    out = subprocess.run(cmd, capture_output=True, text=True, check=True).stdout
    return json.loads(out)


def main():
    login = sys.argv[1] if len(sys.argv) > 1 else None
    data = gql(QUERY_VIEWER) if not login else gql(QUERY_USER, login=login)
    node = data["data"]["viewer" if not login else "user"]
    cal = node["contributionsCollection"]["contributionCalendar"]

    days = [(d["date"], d["contributionCount"])
            for week in cal["weeks"] for d in week["contributionDays"]]
    zero = [d for d, c in days if c == 0]

    print(f"{node['login']}: {len(days)} days, "
          f"{cal['totalContributions']} contributions, {len(zero)} empty days")
    for date in zero:
        print(f"  {date}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
