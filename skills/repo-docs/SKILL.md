---
name: repo-docs
description: "Use when writing, restructuring, migrating, reviewing or auditing repository documentation: a README.md, a docs/ folder, CONTRIBUTING.md, maintainer concepts or specs. Also use before opening a pull request to find documentation a change makes wrong, when a README has grown unwieldy, when starting a new repository, or when the user mentions README structure, docs folder, doc drift, stale docs, concepts, or making documentation consistent across repositories."
license: GPL-3.0-or-later
metadata:
  author: Konrad Michalik
  version: "0.5.0"
  compatibility: "Works on any repository. scripts/check-docs needs Python 3.9+. Optional tooling: markdownlint-cli2, lychee."
---

# Repository Documentation

One house standard, so that every repository reads as if one person wrote it.
Readers scan rather than read, so the standard optimises for finding things:
fixed places, fixed names, examples before prose.

Two failures matter more than prose quality:

1. **Documentation that is confidently wrong.** A stale version matrix costs a
   reader more than no documentation at all.
1. **Documentation nobody can find or finish.** A README that became a manual, a
   wall of text, a page in a place no other repository uses.

## The model in one screen

**Three layers, one entry point each.** No layer links into a layer that is not
meant for its reader. Details: `references/layers.md`.

| Layer | Reader | Entry point | Lives in |
| --- | --- | --- | --- |
| Usage | Everyone who installs the package | `README.md` | `README.md`, `docs/` |
| Development | Contributors and coding agents | `CONTRIBUTING.md` | `CONTRIBUTING.md`, `docs/development/` |
| Concepts | The maintainer only | none | `docs/.concepts/` |

**Seven chapters, fixed names.** A repository leaves chapters out but never
invents new ones. Details: `references/catalog.md`.

| Chapter | Kind | Holds |
| --- | --- | --- |
| `usage` | How-to | One section per task: numbered steps, one result |
| `configuration` | Reference | Every setting: name, type, default, example |
| `reference` | Reference | Attributes, console commands, events, PHP API, output formats |
| `extending` | How-to for developers | Extension points with interface and minimal example |
| `migration` | How-to | One section per breaking change: before and after |
| `background` | Explanation | How it works, limitations, comparison, performance |
| `CONTRIBUTING.md` | Development | Fixed skeleton, see `references/contributing.md` |

**Three tiers, decided by size.**

| Tier | Trigger | Shape |
| --- | --- | --- |
| S | Everything fits a README of about 100 lines | README only |
| M | Any tier-M signal (below) | README + `docs/<chapter>.md` files |
| L | A chapter file passes about 150 lines | That chapter keeps its file as an overview and gains `docs/<chapter>/` subpages |

Tier-M signals, any one is enough: the README passes ~100 lines; two or more
reference tables; a code block over ~20 lines; more than one console command or
attribute to document; a migration between majors; content only a contributor
needs. A rendered site (VitePress, docs.typo3.org) is an output form for tier L,
not a tier: it never changes names or structure.

## Modes

Pick the mode from what the user asked, not from what you find.

| The request | Mode | Reference |
| --- | --- | --- |
| Write, add, restructure, fix, make consistent | **Write** | Steps 1 to 5 below |
| Review, audit, check, "is this still current" | **Review** | Step 1, then 5 and 6 |
| Move existing docs onto this standard | **Migrate** | `references/migrate.md` |
| Before a pull request: what does this change make wrong | **Sync** | `references/sync.md` |
| A new idea, spec or plan; finishing one | **Concept** | `references/concepts.md` |
| Names none of these | **Review**, then ask | |

### Review mode changes no files

Not one: not a typo, not a dead link, not a generated file, not "while I was in
there". Every finding in a review is objectively broken, which is what makes it
a finding, so being obviously broken never licenses a fix. The user asked what
state the repository is in, and an edited repository no longer answers that.

| Rationalisation | Reality |
| --- | --- |
| "The mechanical ones are safe, I will only report the style calls" | Observed in testing: exactly the split an agent reaches for, and the failure |
| "I will fix it and say so in the report" | Then the report describes your work, not their repository |
| "Fixing is more useful than describing" | They asked what state it is in |

A review ends with the findings table, the fix list and an offer to apply it.

## Step 1: Detect archetype and tier

Both are mechanical. Do not ask what kind of project it is if the files say so.

| Signal | Archetype |
| --- | --- |
| `composer.json` `"type": "typo3-cms-extension"`, or `ext_emconf.php` | TYPO3 extension |
| `composer.json` without `bin`, other type | PHP library |
| `bin` in `composer.json` / `package.json`, or a `bin/` directory | CLI tool |
| `Package.swift`, `*.xcodeproj`, `Info.plist` | macOS app |

Mixed signals take the union of required sections and the more specific install
instructions. No match (npm package, Python package, skill): start from
`assets/templates/README.library.md`, write Installation from how it is really
distributed, and carry on. The archetype only picks the README template.

Then pick the tier from the table above, and run the checker that ships with
this skill to see where the repository stands. It sits next to this file:
`scripts/check-docs <repository>` (Python 3, no dependencies). `--warn-only`
keeps the exit code at 0 during a migration.

## Step 2: Write or fix the README

Read `references/readme.md`. The essentials:

- One H1, always, inside the centred block if there is one.
- The "why" is unlabelled prose under the header, two to four sentences.
- The section vocabulary below is closed. Emoji on H2 only, never on H3.
- Start from `assets/templates/`, then strip every HTML comment, unused heading
  and `{placeholder}`.

| Glyph | Section | Notes |
| --- | --- | --- |
| ✨ | Features | At tier M/L each bullet links into `docs/` |
| 🔥 | Installation | `### Requirements`, then per method |
| 🚀 | Quick start | The one path that works. Never collapsed |
| ⚡ | Usage | Tier S only; at M/L this is `docs/usage.md` |
| ⚙️ | Configuration | Tier S only, or app first-launch setup |
| 📖 | How it works | Only where the mechanism is non-obvious |
| 🧩 | Extending | Tier S only |
| 🔒 | Security | |
| 🐛 | Troubleshooting | |
| 🔗 | Related | Sibling packages |
| 📚 | Documentation | Tier M/L: the chapter table |
| 🧑‍💻 | Contributing | Links to `CONTRIBUTING.md` |
| 💎 | Credits | |
| ⭐ | License | |

## Step 3: Write `docs/` pages (tier M and L)

Read `references/catalog.md` for the chapters, `shared/references/growth.md`
for names, growth and navigation, and `references/patterns.md` for the page
shapes. The essentials:

- Only the seven chapter names at the top of `docs/`, plus `README.md`,
  `images/`, `development/` and `.concepts/`. Everything lowercase-kebab.
- One kind per page: how-to, reference or explanation, never mixed.
- Every page opens with one sentence of purpose, then code, table, example.
  No paragraph over three sentences.
- Commands, attributes, configuration and migrations use the fixed patterns.
- `docs/README.md` indexes every chapter; a chapter file indexes its subpages;
  subpages carry a breadcrumb on line 1.

## Step 4: Give every documented thing an example

Every command, configuration option, attribute, extension point and linked
feature bullet gets an example with real names from a plausible project. The
minimal example stays visible; full versions, format variants and long output
go into a `<details>` accordion with a summary that says what is inside.
Never collapse the Quick start or anything a reader searches for by name. Rules
and syntax traps: `references/patterns.md`.

## Step 5: Verify before claiming done

1. Run `scripts/check-docs`. Fix every error; justify every remaining warning.
1. Run `references/freshness.md`: every claim the code decides (versions,
   commands, keys, install commands, badges) is checked against the code.
1. Reverse-outline each page: list its headings as a reader scans them and check
   they lead from "what is this" to "it works" without jumps.

## Step 6: Review mode output

A table of file, tier, finding and severity, then an ordered fix list. Cite
lines: "License heading uses 📜, standard is ⭐, README.md:187", not "the README
is inconsistent". Rank by reader cost: a wrong version matrix outranks a wrong
glyph, always.

## Style

English for everything committed to a repository. No marketing words. State
limitations plainly. Details: `references/style.md` (language) and
`shared/references/style.md`.
