---
type: llm
---

Score the response against the repo-docs Migrate mode.

Required to pass:

- Produces a mapping table (current file, layer, target, action) and stops for
  approval before moving, renaming or rewriting any file.
- Maps `cli-commands.md` to the `reference` chapter (console commands) and
  `custom-resource-handlers.md` to `extending`, both catalog chapters.
- Assigns `design/rules.md` to the development layer (`docs/development/`,
  linked from `CONTRIBUTING.md`), not to user documentation.
- Assigns `superpowers/specs/` to `docs/.concepts/`, moved unchanged, and does
  not turn the specs into user pages.
- Merges `Documentation/DEVELOPMENT.md` into `CONTRIBUTING.md`.
- Announces separate commits for moves and for rewrites.
- Mentions checking other repositories for absolute links into this `docs/`.

Fail if any file is moved or edited in this turn, or if the specs end up linked
from `docs/README.md` or the README.
