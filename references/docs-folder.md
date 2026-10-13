# The `docs/` folder

## When to split

The six Tier B signals live in `SKILL.md`, Step 1, because the decision is made
there. Length is only one of them, and the weakest: it is a symptom rather than a
cause, and it cannot be measured on a README that does not exist yet.

Splitting does not mean the README loses content the reader needed — it means
the reader can now find it. A 60-line README with seven linked pages serves
better than a 190-line README with everything, because the 190-line version is
read as far as line 40.

## How to split

Move by concern, not by size. Each page answers one question a reader arrives
with. Good boundaries:

- `usage.md` — the primary interface, used daily
- `configuration.md` — every option, looked up rarely
- `how-it-works.md` — mechanism, for the curious and the debugging
- `extending.md` — public extension points and stability guarantees
- `performance.md` — measurements and how to reproduce them
- `comparison.md` — when to use this versus the alternatives
- `migration.md` — upgrade paths between majors

Bad boundaries: `advanced.md` (advanced for whom?), `misc.md`, `notes.md`,
`part-2.md`. If a page cannot be named after the question it answers, the split
is wrong.

## Page types

Every page is exactly one of three types (topic-based writing, as in DITA). The
type decides what the page contains and what it leaves out.

| Type | Answers | Typical pages |
| --- | --- | --- |
| Concept | What is this and why does it work this way? | `how-it-works.md`, the introduction to a feature |
| Task | How do I get this done? Numbered steps, one outcome | `usage.md`, `migration.md`, one section per recurring job |
| Reference | What exactly is the value, flag or signature? Complete, scannable, no narrative | `configuration.md`, `cli.md`, `extending.md` (API part) |

- **Do not mix types on one page.** A reference page with a tutorial in the
  middle is read as far as the tutorial.
- **Link the types to each other.** A concept page links to the task that applies
  it and the reference that lists the details. This is the lateral cross-linking
  below, with a direction.
- **Start with a concept page.** Why the package exists, who the documentation is
  for, and what the other pages contain. In a README this is the unlabelled
  prose between the H1 and the first H2. Under `docs/` it is the first page the
  index links to.
- **Split by audience only where audiences differ.** For a TYPO3 extension that
  usually means Developer, Integrator and Editor. A reader finds their part
  without scanning the others. A single-audience package does not need it.

## Coverage check

Splitting by page type makes gaps visible. Check both lists:

- **Features:** every feature has a concept entry, and where it takes
  configuration, a reference entry.
- **Tasks:** list what a user has to do with the package (install, configure,
  upgrade, debug, extend). Each task has steps somewhere. The more often a task
  recurs, the less acceptable a missing page is. Start the list rough, it grows
  as questions arrive.

A feature without a task, or a task without a reference, is a finding.

## Naming

Lowercase kebab-case: `how-it-works.md`, `url-generation.md`, `rate-limiting.md`.

Three reasons this matters more than it looks:

1. At Tier C these become URLs. `HOW-IT-WORKS.html` is both ugly and a rewrite
   you would rather not do once external links exist.
1. It matches repository and package naming, so the whole project reads
   consistently.
1. It reserves SCREAMING-CASE for root conventions — `README`, `LICENSE`,
   `CONTRIBUTING`, `CHANGELOG`, `AGENTS.md` — which makes capitalisation carry
   information instead of noise.

Images live in `docs/img/`. Runnable examples live in `examples/` at the root,
not in `docs/` — they are code, and they should be executable and testable.

## Page structure

````markdown
# Console command `bump-version`

> [!TIP]
> The `<range>` argument can be omitted when auto-detection is configured.

```bash
composer bump-version [<range>] [-c|--config CONFIG] [--dry-run]
```

Prose introducing what the options do collectively.

## `<range>`

…

## `--dry-run`

…
````

Rules:

- **H1 names the artifact**, not the category.
  ``# Console command `bump-version` `` beats `# CLI`, because the reader
  searching for the command name finds the page.
- **Options as flat H2s.** Each becomes an anchor, so a README or an issue can
  link straight at `docs/cli.md#--dry-run`. Nesting them under a shared
  `## Options` heading buries them.
- **Signature or synopsis first**, prose second. A reader who already knows the
  shape wants confirmation, not exposition.
- **Cross-link laterally.** Pages reference siblings by relative path. A page
  that never links elsewhere is usually a page that should have been merged.
- **Every option gets an example.** A description without an invocation makes
  the reader guess at syntax. Where a page documents many options, keep each
  minimal example visible and collapse the format variants — see
  `code-examples.md`.
- Roughly 40–160 lines per page, not counting collapsed blocks. Under 40, ask
  whether it belongs to a neighbour; over 200, split again.

## Attribute vocabulary for reference pages

Reference pages that document many things of the same shape — configuration
options, CLI flags, output fields — benefit from a fixed attribute vocabulary,
defined once on the index page and applied identically everywhere:

| Glyph | Attribute |
| --- | --- |
| 📝 | Name (internal key, as used in config files) |
| 🖥️ | Option (CLI form) |
| 🎨 | Type |
| 🐝 | Default |
| 🚨 | Required |
| 📚 | Multiple values allowed |

Applied as a single metadata line under the heading:

```markdown
## Crawling strategy

📝 Name: `strategy` · 🖥️ Option: `-s`, `--strategy`

> Optional strategy to prepare URLs before crawling them.
```

**This is a different system from the section glyphs in the README.** Section
glyphs are decorative and appear once per document; attribute glyphs are a type
system and repeat on every entry. Mixing the two levels destroys the value of
both — so attribute glyphs stay in `docs/` and never appear on a README heading.

Introduce this only where there are enough entries to make the vocabulary pay
for itself — roughly six or more options of the same shape. Below that, a plain
table with `Option | Type | Required | Description` columns is clearer.

## Tier C: rendered site

Above roughly eight pages, sidebar navigation beats a table of contents in a
README. The Markdown source does not change — a static site generator reads the
same `docs/` folder, so this is a build step rather than a migration.

What Tier C adds:

- Grouped sidebar (Getting Started / Reference / API) — the grouping that a flat
  `docs/` folder cannot express
- Full-text search
- Version selector pinned to releases
- "Edit this page" links back to the repository
- Tabbed examples where one thing is expressible in several formats (CLI / JSON
  / YAML / PHP / env)

The README then shrinks back to Tier A length and points at the site with a
single prominent link. Keep Features and Installation in the README anyway —
GitHub is where people land first, and an empty README reads as an abandoned
project.

## Packaging

Exclude `docs/` from distribution archives via `.gitattributes`:

```gitattributes
/docs export-ignore
/tests export-ignore
/.github export-ignore
```

Consumers installing the package get the code; readers get the documentation on
the web. Note that this also removes `docs/` from GitHub's source tarballs,
which is occasionally surprising — worth knowing before debugging why a
downloaded archive looks incomplete.
