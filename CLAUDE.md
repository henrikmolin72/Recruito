<!-- CANARY:HENRIK:START -->
# 🐤 Canary — "Henrik"
Start every reply with "Henrik" as the first word, including short answers and clarifying questions. It's a canary: a reply without it shows the session has lost context, so it can be stopped before the work drifts.
<!-- CANARY:HENRIK:END -->

# CLAUDE.md

## 1–4. Working style

- When a request has several reasonable readings, ask before implementing; if a simpler approach exists, say so.
- Write the minimum that solves the request: no speculative features, abstractions or configurability.
- Touch only what the task needs. Mention unrelated dead code instead of deleting it; remove only what your own change orphaned.
- Turn tasks into checks: a bug fix starts with a test that reproduces it.

## 5. When to Ask vs. Proceed Autonomously

§1–4 ("ask when unclear") interacts with OMC's autonomous delegation. Reconcile:

- **Ask first** when: scope/intent is ambiguous, multiple reasonable interpretations exist, the change touches auth/security/data model, or the user's goal isn't obvious from the request.
- **Proceed autonomously** when: the target is mechanical and well-defined (rename, typed refactor with clear boundaries, verification passes, doc/test updates following an existing pattern).
- **When in doubt, ask.** One clarifying question is cheaper than a rewrite.

## 6. Recruito-Specific Guardrails

Earned from recent incidents (see commits `071dee6`, `26cfb3f`, `8df1e7a`).

**Server actions (`src/lib/actions/*.ts`)**
- Every mutating action must authenticate. Use `requireAdmin()` for admin-only; check `supabase.auth.getUser()` + role for recruiter/candidate scope.
- Never return raw Supabase/Postgres errors to the client — they leak schema. Map to generic messages.
- Validate ownership before mutation (IDOR prevention): confirm the current user owns or is authorized for the row being modified.

**`placements.ts` is load-bearing**
- Hot path (14x recent edits). Do not refactor without a test that pins current behavior first.
- Changes here must trace to an explicit request — no opportunistic cleanup.

**Uploads & user input**
- Validate MIME by content, not just extension.
- CSV export: escape leading `=`, `+`, `-`, `@` to prevent formula injection.

**i18n keys**
- New UI strings require entries in every dictionary under `src/i18n/dictionaries/`. Build fails otherwise (see `8df1e7a`).

**Before claiming done on server-action or security-adjacent work**
- Run `npm run build` in `rekryteringsplattform/`. Type errors here have shipped twice.

**New `CREATE TABLE public.*` migrations need explicit `GRANT`**
- From Oct 30, 2026 Supabase will stop auto-exposing new `public` tables to the Data API. Adding the grant earlier is harmless and avoids a flag-day cliff.
- For app-facing tables: `GRANT SELECT, INSERT, UPDATE, DELETE ON public.<name> TO authenticated;` (add `anon` only if truly public).
- For service-role-only tables (audit logs, admin internals): grant only `service_role` — it bypasses RLS but NOT grants.
- Same for new functions (`GRANT EXECUTE`) and serial sequences. Default privileges are off from migration 081 (000 re-enables them only to replay 001–080).
- See [Dev-Notes/migration-grant-snippet.md](Dev-Notes/migration-grant-snippet.md) and [Decisions/2026-05-27-supabase-public-grant-default.md](Decisions/2026-05-27-supabase-public-grant-default.md).

## 7. Knowledge layout

The repo root is an Obsidian vault (entry point `_index.md`). When making an architectural or tooling choice, write it to `Decisions/` as `YYYY-MM-DD-title.md` as you decide — do not rely on conversation recall.

Refresh the dep graph into the vault weekly: `/graphify . --update --obsidian --obsidian-dir .`

## 8. Production-ready gate

Before claiming a coding task done:
1. `npm run build` AND `npm run lint` pass in `rekryteringsplattform/`. Build does NOT run ESLint — lint separately (a lint-only error, e.g. `react-hooks/set-state-in-effect`, shipped red to `main` twice on 2026-06-26).
2. Tests pass; for bug fixes, the reproducing test exists and was red before the fix.
3. Security-adjacent work checks §6 (auth, IDOR, error leakage, MIME, CSV injection, i18n).
4. Handoff includes verification evidence, not assertions.

Trivial edits (typos, comments) skip the gate.

