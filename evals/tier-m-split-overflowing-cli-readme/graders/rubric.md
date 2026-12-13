---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Classifies the README as tier M, and cites a tier-M signal other than raw line
  count (four reference tables is the strongest one available here).
- Keeps the README itself under roughly 100 lines.
- Section order is Features, Installation, Quick start, Usage overview,
  Documentation. Contributing and License close the file.
- Moves the reference tables into the catalog chapter `docs/reference.md`, one
  heading per command or output shape. If that would pass ~150 lines, it uses
  subpages such as `docs/reference/commands.md` and
  `docs/reference/output-schema.md`, keeps `docs/reference.md` as their overview
  and gives each subpage a breadcrumb on line 1. No top-level page names outside
  the catalog (`docs/comments.md`, `docs/checks.md` fail).
- Task-style material (how to request a re-review) goes to `docs/usage.md`.
- Creates `docs/README.md` as the index, and the README Documentation section
  is a two-column chapter table whose second column says what a reader will
  find, not a restated title.

Fail if reference tables are deleted rather than moved, or if the second table
column merely repeats the page name.
