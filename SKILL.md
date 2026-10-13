---
name: repo-docs
description: "Use when writing, restructuring, reviewing or auditing repository documentation: a README.md, a docs/ folder, CONTRIBUTING.md or CHANGELOG.md. Also use when a README has grown unwieldy, when documentation may no longer match the code, when starting a new repository, or when the user mentions README structure, docs folder, doc drift, stale docs, or making documentation consistent across repositories."
license: GPL-3.0-or-later
metadata:
  author: Konrad Michalik
  version: "0.4.0"
  compatibility: "Works on any repository. Some freshness checks need the project manifest (composer.json, package.json, Package.swift, Cargo.toml). Optional tooling: markdownlint-cli2, lychee."
---

# Repository Documentation

Documentation is a deliverable, not an afterthought. This skill encodes one house
standard so that thirty repositories read as if one person wrote them — because
one person did.

Two failure modes matter more than prose quality:

1. **A README that has quietly become a manual.** Reference material accretes
   until nobody reads the top of the file any more.
1. **Documentation that is confidently wrong.** A stale version matrix or a
   command that no longer exists costs a reader more than no documentation at
   all, because they trust it.

The rules below exist to make both mechanically detectable rather than a matter
of taste.

## Modes

Pick the mode from what the user asked for, not from what you find once you
start looking.

| The request | Mode |
| --- | --- |
| Names a change: write, add, restructure, split, fix, update, make consistent | **Write** |
| Names an inspection: review, audit, check, have a look, "is this still current" | **Review** |
| Names neither | **Review**, and ask before going further |

**Write** — follow Steps 1 to 5.

**Review** — run Step 1 to establish archetype and tier, read Steps 2 to 4 as
the criteria you are measuring against, run Step 5, report as Step 6.

### Review mode changes no files

Not one. Not the obvious ones, not first, not while you are in there.

**No exceptions:**

- Not a broken anchor, a typo, or a dead link
- Not when the fix is shorter than the finding that describes it

| Rationalisation | Reality |
| --- | --- |
| "This one is objectively broken, so fixing it is not a decision" | Every finding in a review is objectively broken. That is what makes it a finding. If that licensed a fix, review mode would never change nothing. |
| "The mechanical ones are safe, I will only report the style calls" | Observed in testing: this is exactly the split an agent reaches for, and it is the failure. The user asked to see the list, not the leftovers. |
| "It is a generated file, regenerating is not really editing" | It is usually the finding with the highest reader cost, which makes reporting it the point rather than the formality. |
| "I was already in the file" | Proximity is not permission. |
| "Fixing is more useful than describing" | Useful to whom? They asked what state the repository is in. An edited repository no longer answers that question. |
| "I will fix it and say so in the report" | Then the report describes your work instead of their repository, and they cannot tell which findings were ever real. |

**Red flags. Any of these means you have left review mode:**

- "Fixed" as a heading in a review report
- "while I was in there", "this one was trivial"
- A write tool call in a turn that opened with "have a look at"

A review ends with the findings table, the fix list, and an offer to apply it.
Nothing else.

## Step 1: Detect archetype and tier

Both decisions are mechanical. Do not ask the user what "kind" of project it is
if the repository already says so.

### Archetype

| Signal | Archetype |
| --- | --- |
| `composer.json` with `"type": "typo3-cms-extension"`, or `ext_emconf.php` | **TYPO3 extension** |
| `composer.json` without a `bin` entry, `"type": "library"` | **PHP library** |
| `bin` entry in `composer.json` / `package.json`, or a `bin/` directory | **CLI tool** |
| `Package.swift`, `*.xcodeproj`, `Info.plist` | **macOS app** |

Mixed signals are possible and fine — a CLI tool distributed as a Composer
package is both. When two archetypes apply, take the union of their required
sections and use the more specific installation instructions.

**When no row matches** — an npm library, a Python package, a Claude skill, a
docs-only repository — do not stop and do not invent a fifth archetype. The
archetype decides only two things: which template to start from, and what goes
in `🔥 Installation`. The skeleton, the section vocabulary, the tier rules and
everything in Steps 3 to 5 are archetype-independent. So take
`assets/templates/README.library.md` as the base, write the installation section
from however the thing is actually distributed, and carry on.

### Tier

The tier decides where content lives. It follows from size, not from how
important the project feels.

| Tier | Trigger | Shape |
| --- | --- | --- |
| **A** | none of the Tier B signals below | README only |
| **B** | any one Tier B signal | README + `docs/` |
| **C** | `docs/` exceeds ~8 pages | README + `docs/` + rendered site |

**Tier B signals. Any single one is enough:**

- The README exceeds ~120 lines
- A section has grown H4s
- Two or more reference tables (flags, options, output shapes)
- A code block over ~20 lines
- Content only a contributor needs, not a user
- The same concept explained twice at different depths

Length is listed first because it is the one people check, but it is the weakest
of the six: it can only be measured on a README that already exists, and it says
nothing when you are writing one from scratch. The other five work either way.

A 130-line README that is genuinely one coherent narrative is fine. A 190-line
README containing four reference tables is Tier B whichever threshold you prefer,
and if you find yourself arguing that this particular README is the exception, it
is not.

At Tier C the README shrinks back to Tier A size: the site carries navigation,
so the README becomes a launcher pointing at it.

## Step 2: Write or fix the README

Read `references/readme.md` for the section order per archetype and the full
rules. The essentials:

- **One H1, always** — including apps that lead with a centred HTML block. Put
  the H1 inside the block. Auto-generated outlines and markdownlint both depend
  on it.
- **The "why" is unlabelled prose** between the H1 and the first H2, not a
  `## Why` section. A reader skips sections; they do not skip the first
  paragraph. Two to four sentences: what problem existed, why the obvious
  alternative did not solve it.
- **Section vocabulary is fixed** (see below). Same concept, same glyph, every
  repository.
- **Emoji on H2 only, in a README.** Never on H3, never inline in prose.
  `### Requirements`, `### Composer`, `### TER` stay bare. The one exception is
  the attribute vocabulary used on `docs/` reference pages, which is a separate
  system that deliberately runs inline: see `references/docs-folder.md`. It never
  appears in a README.
- **Start from `assets/templates/`, then strip it.** Every template ships HTML
  comments telling you what to fill in and what to delete. They are instructions
  to you, not content. Remove every one before the README ships, together with
  any heading you did not fill and every `{placeholder}` you did not replace. A
  shipped README containing `{vendor}/{package}` is worse than no README, and
  the comments are invisible on GitHub, so nothing will remind you.

### Section vocabulary

Use exactly these. When a section is not needed, omit it — do not invent a new
glyph, and do not repurpose one.

| Glyph | Section | Notes |
| --- | --- | --- |
| ✨ | Features | Bulleted; at Tier B each bullet links into `docs/` |
| 🔥 | Installation | `### Requirements`, then per method |
| 🚀 | Quick start | The one path that works. One code block, no options |
| ⚡ | Usage | Full surface. Only when it exceeds one code block |
| ⚙️ | Configuration | |
| 📖 | How it works | Mechanism, for the curious reader |
| 🏗️ | Architecture | File/module layout |
| 🧩 | Extending | Public extension points |
| 🔒 | Security | |
| 🐛 | Troubleshooting | |
| 📚 | Documentation | The `docs/` index. Tier B and C only |
| 🔗 | Related | Sibling packages |
| 🧑‍💻 | Contributing | Links to `CONTRIBUTING.md` |
| 🛠️ | Development | Only if genuinely distinct from Contributing |
| 💎 | Credits | |
| ⭐ | License | |

Quick start and Usage are different sections, not synonyms. If a project has
only one, it is almost always Quick start.

## Step 3: Organise `docs/` (Tier B and C)

Read `references/docs-folder.md`. The essentials:

- **Lowercase-kebab filenames**: `usage.md`, `how-it-works.md`,
  `url-generation.md`. These become URLs at Tier C; SCREAMING-CASE would have to
  be rewritten later. Reserve uppercase for root conventions (`README`,
  `LICENSE`, `CONTRIBUTING`, `CHANGELOG`, `AGENTS.md`).
- **One type per page**: concept, task or reference, never mixed. Run the
  coverage check (every feature and every recurring task has a home) from
  `references/docs-folder.md`.
- **One page per concern**, H1 naming the artifact rather than the category:
  ``# Console command `bump-version` ``, not `# CLI`.
- **Options as a flat H2 level** — ``## `--dry-run` `` — so each is linkable and
  the page stays scannable.
- **The README index is a two-column table**: page and what is inside it. The
  second column tells the reader why to click, which a bare list does not.

## Step 4: Give every documented thing an example

Read `references/code-examples.md`. An example answers in three lines what a
paragraph answers in ten, and answers it in a form the reader can paste. Treat a
missing one as a gap, not a stylistic choice.

Mandatory: every CLI command, every configuration option, every public API entry
point, every extension point, every linked feature bullet. Use real names from a
plausible project, not `foo`/`MyClass` — the reader is mapping the example onto
their own situation and concrete names give them something to map.

**Collapse the optional half, never the necessary one.** The default shape is a
minimal visible block followed by a `<details>` accordion holding the full
version, the other formats, or the long output. Never collapse the Quick start,
anything needed for first success, or reference material a reader will search
for — find-in-page does not reach inside a closed `<details>`, so a collapsed
flag name reads as undocumented.

Watch the blank lines: one after `</summary>` and one before `</details>`, or
GitHub renders the fenced block as literal text. And write summary text that
says what is inside — "Click to expand" trains readers to stop clicking.

## Step 5: Verify before claiming done

Run `references/freshness.md`. Every claim in the documentation that restates
something the code decides gets checked against the code — version matrices,
command names, configuration keys, badge targets, install commands, links.

Then reverse-outline the result: list the headings of each page, as a reader
would scan them, and ask whether the order carries someone from "what is this"
to "it works" without gaps or jumps back. Reorder before polishing sentences.

Then apply the reader test: hand the README alone to a fresh agent with no
repository access and have it attempt installation and first use. Whatever it
cannot do, the README does not say. This catches omissions that no rule does,
because the gaps are invisible to whoever already knows the answer.

## Step 6: Review mode output

Report as a table — file, tier, findings, severity — followed by an ordered fix
list, highest impact first. Cite specific line ranges. "The README is
inconsistent" is not a finding; "License heading uses 📜, house standard is ⭐,
line 187" is.

Rank by reader cost, not tidiness: a wrong version matrix outranks a wrong
glyph, always.

## Style

Read `references/style.md` for prose guidance and
`references/code-examples.md` for examples. In brief: English for anything
committed to a repository, regardless of the conversation language. No marketing
vocabulary. State constraints and known gaps plainly — a documented limitation
is information, a hidden one is a bug report waiting to happen.
