# Decisions

One file per decision. Template:

```
# YYYY-MM-DD — Short title

**Context:** what prompted the decision
**Decision:** what we chose
**Alternatives:** what we rejected and why
**Consequences:** what this unlocks / locks in
```

## Log

- [[2026-04-22-tooling-cleanup]] — Killed claude-mem, disabled feature-dev, consolidated memory layers
- [[2026-04-22-no-gstack]] — Rejected gstack install; OMC + superpowers already cover it
- [[2026-12-08-repo-deny-rules]] — Deny rules for irreversible actions (env reads, force push, reset --hard, clean) committed to repo
- [[2026-12-18-lessons-from-beauty-app]] — Beauty app post-mortem: unit economics first, avoid own training data, spike the riskiest capability; Recruito needs AI spend cap before re-enabling
