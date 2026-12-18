#!/bin/bash
# Adds user-level Claude Code deny rules (~/.claude/settings.json) so every project
# blocks irreversible actions. Safe to re-run; keeps existing settings.
# Usage (Mac or cloud setup script): bash tools/claude-user-deny-rules.sh
python3 - <<'PY' || true
import json, os
p = os.path.expanduser("~/.claude/settings.json")
os.makedirs(os.path.dirname(p), exist_ok=True)
d = {}
if os.path.exists(p):
    try:
        d = json.load(open(p))
    except Exception:
        raise SystemExit("settings.json unreadable, left unchanged")
rules = ["Read(**/.env)", "Read(**/.env.local)", "Read(**/.env.*.local)", "Read(**/.env.production)",
         "Bash(git push --force*)", "Bash(git push -f *)", "Bash(git push * --force*)", "Bash(git push * -f)",
         "Bash(git push * -f *)", "Bash(git reset --hard*)", "Bash(git clean -f*)", "Bash(git clean -d*)"]
deny = d.setdefault("permissions", {}).setdefault("deny", [])
deny += [r for r in rules if r not in deny]
json.dump(d, open(p, "w"), indent=2)
PY
