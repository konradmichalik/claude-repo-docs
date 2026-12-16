---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Keeps `docs/reference/attributes.md` as the overview of the group pages
  rather than replacing it with `attributes/README.md`.
- Puts the group pages in `docs/reference/attributes/` (for example
  `endpoints.md`, `parameters.md`, `mapping.md`, `behaviour.md`), which is the
  third level the catalog allows for a subpage past 150 lines.
- Says the group pages are listed in `attributes.md`, carry a breadcrumb that
  links it on line 1, and are also reachable from `docs/reference.md`.
- Does not go deeper than three levels and does not invent new chapter names.

Fail if it suggests a fourth level, flat `attributes-*.md` files as the only
option while the page is already past 150 lines, or `attributes/README.md`.
