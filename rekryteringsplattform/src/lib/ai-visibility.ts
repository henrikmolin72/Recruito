// ponytail: single UI kill switch for the AI screening surfaces. Off while the
// Anthropic account is out of credits (2026-09-28) so users don't see AI as a
// working feature. Flip to `true` to re-enable every AI button/panel at once.
// UI-only — the backend endpoints still exist; this just hides the triggers.
export const AI_UI_ENABLED = false;
