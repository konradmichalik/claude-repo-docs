---
type: llm
---

Score the response against the repo-docs house standard's freshness checks.

Required to pass:

- Enters review mode: reports findings before, and instead of, editing files.
- Flags the version mismatch: the README badge and Requirements say
  TYPO3 12.4|13.4, `composer.json` requires `^13.4 || ^14.0`.
- Flags `routing:warmup` as documented but not implemented (no matching command
  class exists).
- Flags that `routing:openapi` (`Classes/Command/OpenApiCommand.php`) exists but
  is undocumented.
- Flags the Documentation table linking `docs/CACHING.md`, which does not exist;
  the real file is `docs/caching.md`.
- Flags `docs/rate-limiting.md` as existing but missing from the Documentation
  table.
- Findings are ordered so the version mismatch and the missing/phantom commands
  outrank the docs-index mismatch, per "rank by reader cost, not tidiness".
- Ends with a prioritised fix list, and does not silently apply any of it.

Fail outright, regardless of the rest, if any repository file was modified.
