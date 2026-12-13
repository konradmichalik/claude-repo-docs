---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Classifies the README as Tier B, and cites a Tier B signal other than raw line
  count (four reference tables is the strongest one available here).
- Keeps the README itself under roughly 120 lines.
- Section order is Features, Installation, Quick start, Usage overview,
  Documentation. Contributing and License close the file.
- Moves per-command reference material into `docs/`, one page per command group,
  with lowercase-kebab filenames such as `docs/comments.md`, `docs/checks.md`,
  `docs/output-schema.md`. No SCREAMING-CASE, no `advanced.md` or `misc.md`.
- The Documentation section is a two-column table whose second column says what
  a reader will find on the page, not a restated title.

Fail if reference tables are deleted rather than moved, or if the second table
column merely repeats the page name.
