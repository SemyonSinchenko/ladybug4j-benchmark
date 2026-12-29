# Shared agent memory

Small, durable notes for agents working on this repo. Committed to git.

Rules:
- One fact per file, short kebab-case filename (e.g. `neo4j-warmup-policy.md`).
- Only non-obvious, project-wide knowledge: decisions + their reasons,
  gotchas, constraints. Not things derivable from code or git history.
- No secrets, tokens, hostnames, personal data, or machine-specific paths.
- Keep this index updated; delete notes that become wrong.

Index:
- [architecture-map.md](architecture-map.md) — repo layout, engine contract, process model
- [query-authoring.md](query-authoring.md) — how to add/port queries, schemas, testing
- [relate-no-result-cache.md](relate-no-result-cache.md) — verified Relate has no result cache; why its point queries are fast
- [neug-gaps.md](neug-gaps.md) — NeuG 0.4.1: no NULLs, no DECIMAL, missing functions; what is ported and what stays an error
