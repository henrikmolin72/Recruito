# 2026-11-29 — pstack as the standard agent workflow

**Context:** Agent-written code has shipped with type errors, lint errors and security gaps (CLAUDE.md §6, §8). We want one shared, rigorous workflow for coding agents: verify against the real artifact, smallest change, root-cause fixes, deliberate subagent use.

**Decision:** Enable pstack (Lauren Tan / poteto, MIT) at project scope from the official upstream marketplace `cursor/plugins` (`pstack@cursor-plugins`, Claude Code build in `harness/pstack/claude-code`, v0.15.49 at decision time). Configured in `.claude/settings.json` (`extraKnownMarketplaces` + `enabledPlugins`). Usage rules and precedence in CLAUDE.md §9; Recruito guardrails (§5, §6, §8) win on conflict.

**Alternatives:** Third-party ports (`backnotprop/pstack`, `michael-denyer/pstack-claude`, `ericlitman/open-pstack`) — rejected, upstream ships its own Claude Code build. Vendoring the skills into `.claude/skills/` — rejected, loses updates and adds ~8 MB to the repo.

**Consequences:**
- ~4.8k tokens always-on context per session (skill descriptions), per `claude plugin details`.
- No hooks or MCP servers; bundled TS/shell scripts run only when a skill step calls them.
- Auto-update is off for third-party marketplaces; update with `claude plugin update pstack@cursor-plugins`.
- Cursor-only steps (Bugbot, Automations, `cursor-team-kit` `/deslop`) are skipped in Claude Code.
- Model choices live in user-level `~/.claude/rules/pstack-models.md`, not the repo; absent → pstack defaults.
