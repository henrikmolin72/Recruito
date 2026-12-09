# 2026-12-08 — Deny rules for irreversible actions live in the repo

**Context:** Lydia Hallie (Claude Code team) — "Rethinking Claude Code Best Practices" (ai.engineer talk, read via a dev.to summary): put irreversible actions behind deny rules and commit them to the repo, so cloud sessions and fresh checkouts get them too. Recruito had no `.claude/settings.json`; any deny rules lived only in personal user settings.

**Decision:** `.claude/settings.json` (committed) denies reading real env files (`.env`, `.env.local`, `.env.*.local`, `.env.localstack`, `.env.production`, `env.local.rtf*`), `git push --force`/`-f` in any position, `git reset --hard` and `git clean -f/-d`. `.env.example` files stay readable. Test per rule: "could we undo it if Claude got it wrong once?"

**Alternatives:** Stop hook blocking on red lint/typecheck, wiring `security-gate.py`/`i18n-gate.py` in repo settings, OS sandbox — deferred by Henrik. CLAUDE.md slimmed the same day (Henrik approved proposals 1–3): calmer canary wording, §1–4 condensed to four lines, §7 folder list dropped. §5, §6, §8 and section numbers unchanged (other docs cite §6/§7/§8).

**Consequences:** Deny wins over any allow in any scope (verified 2026-12-08 with headless `claude -p --allowedTools Read Bash` in a throwaway repo: all denied variants blocked, `git status`/`git log`/`.env.example` unaffected). Bash rules match the command text only: `sh -c`, `/usr/bin/git`, `find -delete` are not covered. Needing a real force-push or reset means doing it by hand in a terminal.

**Update 2026-12-09 — user level too:** `tools/claude-user-deny-rules.sh` merges the same irreversible-action rules (minus Recruito-only env names) into `~/.claude/settings.json`, so every project gets them. Run once on the Mac; the cloud environment "Rekryto" runs the same code in its setup script. Verified in a throwaway repo without project settings: `.env` read and `git reset --hard` denied, `.env.example` and `git status` allowed.
