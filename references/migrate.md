# Migrate mode

Moves an existing repository onto the standard. Nothing is moved, renamed or
rewritten before the user has approved the mapping.

## 1. Inventory

Run `scripts/check-docs --warn-only` and list every documentation file: README,
`CONTRIBUTING.md`, `AGENTS.md`, everything under `docs/` and `Documentation/`,
with its line count.

Search other repositories of the same owner that are available locally or on
GitHub for absolute links into this repository's `docs/`. Those links break on
a move and need a follow-up change in the other repository.

## 2. Mapping table

One row per file or section, and stop here for approval:

| Now | Layer | Target | Action |
| --- | --- | --- | --- |
| `docs/cli-commands.md` | usage | `docs/reference.md` → `## Console commands` | move, rewrite to command pattern |
| `docs/design/rules.md` | development | `docs/development/design-rules.md` | move, link from CONTRIBUTING |
| `docs/superpowers/specs/*` | concepts | `docs/.concepts/` | move unchanged |
| `Documentation/DEVELOPMENT.md` | development | `CONTRIBUTING.md` | merge, delete file |
| README `## ⚡ Usage` (40 lines) | usage | `docs/usage.md` | move |

Also list what is missing against the catalog: commands without an entry,
attributes without an entry, a major release without a migration section, a
missing Quick start. Missing content is reported, not invented.

## 3. Restructure

After approval, in separate commits so the diff stays reviewable:

1. **Moves only.** `git mv` and link fixes, no wording changes. A reviewer can
   see that nothing was lost.
1. **Rewrites.** Bring each page onto its pattern: purpose sentence, tables,
   examples, accordions for output.
1. **Navigation.** `docs/README.md`, chapter overviews, breadcrumbs, the README
   📚 Documentation section and feature links.
1. **Development layer.** `CONTRIBUTING.md` onto the skeleton, `AGENTS.md`
   trimmed, the pull request template line.

Then `scripts/check-docs` must report no errors, and the freshness checks run as
in Step 5.

## 4. Report

Name the follow-ups in other repositories (broken absolute links) and every gap
from the mapping that still needs content from the user.

## What not to do

- Do not move and reword in the same commit.
- Do not delete content because it does not fit a pattern. Find its chapter, or
  ask.
- Do not turn concepts into user documentation during a migration. Concepts
  move unchanged; closing them is Concept mode.
