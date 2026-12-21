# Concepts

Specs, plans, decisions, drafts and ideas for the maintainer. They are working
material, not documentation: once something is built, the result moves to the
usage or development layer and the concept is closed.

## Where and how

- Directory `docs/.concepts/`, never linked from README, `CONTRIBUTING.md` or
  `docs/`. A rendered site excludes it from the build.
- `/docs export-ignore` in `.gitattributes` keeps it out of the package.
- File names start with the date: `2026-09-13-backend-module.md`. Subfolders
  only for a series (`2026-09-bot-inspect/`).
- No required structure, free language. The template
  (`assets/templates/concept.md`) offers a status line and three headings, use
  them or not.
- Planning tools that write elsewhere by default (for example
  `docs/superpowers/`) are pointed at `docs/.concepts/`.

## Concept mode

### Starting a concept

Create `docs/.concepts/<date>-<slug>.md` from the template with
`Status: draft`. Write what the user said, not a plan they did not ask for.

### Closing a concept

Triggered when the user says it is built, or when Review mode finds a concept
whose subject exists in the code.

1. List what of the concept is now behaviour, per layer:
    - things a user must know → the matching usage chapter
    - things a contributor must follow → `CONTRIBUTING.md` or `docs/development/`
    - reasoning, alternatives, history → stays in the concept
1. Show that list and wait for approval.
1. Write the usage and development parts in the house patterns. Never copy
   concept prose into user documentation: it was written for a different reader.
1. Set `Status: done (YYYY-MM-DD)` and add one line naming where the result
   lives. Delete the concept instead if nothing in it is worth keeping.

### Review

Report concepts with `Status: draft` older than six months and concepts whose
subject is clearly built but still marked draft. Do not close them in Review
mode.
