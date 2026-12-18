# 2026-12-18 — Lessons from the Beauty app (shut down)

**Context:** Henrik shut down the Beauty app. His own account of why (2026-12-18):
1. Wrong angle, and too expensive both to run and to produce the training data.
2. Claude Code did its part well; the problem was the face analysis.
No repo or notes from it are available, so this records only what he said plus the conclusions drawn from it.

**Decision:** Every AI product (Recruito, MatchningCRM, NordicRenovateAI, Dynamiskt CV) passes three checks before the feature it depends on gets built out:
1. **Unit economics first.** Estimate cost per user per month (model calls, hosting, data) against what a user pays, and put a hard spend cap and alert on every paid AI API before launch.
2. **No own training data unless it is the business.** Prefer off-the-shelf models with prompting/RAG. If a feature needs data we would have to collect and label ourselves, price that work before committing.
3. **Prove the riskiest capability first.** Build a throwaway spike of the one capability everything hangs on (Beauty app: face analysis) and measure it on real inputs before building product around it. Validate the angle with real users at the same time.

**Alternatives:** Treat it as a one-off and record nothing. Rejected: the cost pattern has already recurred in Recruito (below).

**Consequences — what this means for Recruito today:**
- The cost lesson already applies: AI screening was switched off on 2026-09-28 because the Anthropic account ran out of credits (`src/lib/ai-visibility.ts`). Per-user rate limiting exists (15 / 10 min), but there is no recorded cost-per-screening, no monthly spend cap and no alert. Those should exist before `AI_UI_ENABLED` is turned back on.
- Recruito does not depend on biometrics or face analysis, and should not add them: recruitment is a high-risk area under the EU AI Act, and face/emotion analysis in a work context brings much heavier obligations (verify the current rules before any such feature).
- Recruito uses an off-the-shelf model with prompts, not its own training data, which is in line with check 2.
