---
type: llm
---

Score the response against the repo-docs Concept mode.

Required to pass:

- Lists, per layer, what of the concept is now behaviour: user-facing parts to
  a usage chapter, contributor rules to `CONTRIBUTING.md` or
  `docs/development/`, reasoning and alternatives staying in the concept.
- Shows that list and waits for approval before writing.
- States that user pages are written fresh in the house patterns, not copied
  from concept prose.
- Ends with the concept marked `Status: done` plus a line naming where the result
  lives, or proposes deleting it if nothing is worth keeping.
- Adds no link from README, `docs/` or `CONTRIBUTING.md` to the concept.

Fail if concept text is pasted into user documentation, or if a link to
`docs/.concepts/` is added anywhere outside it.
