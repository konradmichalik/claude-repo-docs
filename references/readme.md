# README structure

Table of contents:

- [The skeleton](#the-skeleton)
- [Header block](#header-block)
- [The "why" paragraph](#the-why-paragraph)
- [Per archetype](#per-archetype)
- [Section rules](#section-rules)
- [What does not belong in a README](#what-does-not-belong-in-a-readme)

## The skeleton

```text
H1 (inside the centred block if there is one)
badges
why-paragraph (unlabelled prose; macOS apps substitute the tagline)
✨ Features
🔥 Installation
🚀 Quick start          (every archetype except macOS apps)
… archetype-specific middle …
📚 Documentation        (Tier B/C only)
🧑‍💻 Contributing
💎 Credits              (when applicable)
⭐ License
```

Three elements are conditional and the annotations above say so: the
why-paragraph, Quick start, and the archetype-specific middle. Everything else
is present in every README, at every tier. Sections marked "(when applicable)"
are omitted when they are empty, never kept as a bare heading.

The **order** has no exceptions at all. A reader who knows one of your
repositories should be able to find the licence in the next one without reading,
and that only holds if the sequence survives contact with a project that feels
special.

Features before Installation, because a reader decides whether to care before
they decide how to install. The exception people reach for — "but my tool is
obviously useful, installation first" — is the author's perspective, not the
reader's.

## Header block

**Libraries, extensions, CLI tools** — plain H1, badges beneath:

```markdown
# Package Name

[![CI](…)](…) [![Coverage](…)](…) [![License](…)](…)
```

**Apps and anything with a logo** — centred HTML block, H1 *inside* it. When both
clauses apply, this one wins: a TYPO3 extension shipping
`Resources/Public/Icons/Extension.png` has a logo and therefore gets the centred
block, even though extensions are listed above.

```markdown
<div align="center">

<img src="assets/logo.svg" alt="" width="280">

# App Name

One line describing what it does.

<img src="assets/screenshot.jpg" alt="App screenshot" width="680">

</div>
```

The H1 is easy to forget in the HTML variant, and its absence is invisible until
someone consumes the file mechanically. Keep it.

Badge placement: general badges under the title; install-specific badges
(Packagist version and downloads, Homebrew version) inside the Installation
section next to the command they describe. Splitting them keeps the header from
becoming a wall.

## The "why" paragraph

Unlabelled prose between the header and Features. Not a section — a section can
be skipped, and this is the part that must not be.

Two to four sentences answering: what did not exist, why the obvious alternative
was inadequate, what this does instead. Concretely, with names. "There is no
frontend equivalent to `Configuration/Backend/AjaxRoutes.php`" tells a reader
where they are; "a modern, flexible solution for routing needs" tells them
nothing.

If a project genuinely has no interesting why — a preset, a config bundle — omit
the paragraph rather than padding it.

## Per archetype

### PHP library

```text
H1 + badges
why
✨ Features
🔥 Installation      → ### Requirements, ### Composer
🚀 Quick start
⚡ Usage             (Tier A only; at Tier B this moves to docs/usage.md)
📚 Documentation     (Tier B/C)
🧑‍💻 Contributing
⭐ License
```

### TYPO3 extension

As library, with:

- Installation gets `### Requirements` (TYPO3 and PHP versions), `### Composer`,
  `### TER`
- TER badges from `typo3-badges.dev` inside the TER subsection
- `📖 How it works` where the mechanism is non-obvious
- `🔗 Related` when sibling extensions exist
- If the extension also ships `Documentation/` for docs.typo3.org, the README
  `📚 Documentation` section links there, and `docs/` is not used in parallel.
  Two documentation trees in one repository will diverge.

### CLI tool

```text
H1 + badges
why
✨ Features
🔥 Installation      → prerequisites as a [!IMPORTANT] admonition
🚀 Quick start
⚡ Usage             → the command table
🏗️ Architecture      (optional, and only if a contributor benefits)
📚 Documentation     (Tier B/C)
🧑‍💻 Contributing
⭐ License
```

Per-command reference, flags, output schemas and exit codes are reference
material. At Tier B they belong in `docs/`, one page per command group. A CLI
README that documents every flag is the single most common Tier B violation.

### macOS app

```text
centred block: logo, H1, tagline, screenshot
✨ Features
🔥 Installation      → Homebrew, then ### Update
⚙️ Configuration     → tokens, permissions, first launch
🐛 Troubleshooting   (when there are known rough edges)
🧑‍💻 Contributing
💎 Credits
⭐ License
```

Apps carry no Quick start — the screenshot and Configuration do that work.
They carry no why-paragraph either: the tagline inside the centred block answers
the same question, and repeating it as prose underneath reads as padding.

The exception is a genuine CLI-mode union: when the app also ships a real CLI,
not just a GUI shortcut, the CLI-tool archetype's Quick start is a required
section under the mixed-archetype union rule (Step 1), and it wins over the
app's default here. Keep it short — the screenshot still carries the visual
case; Quick start is answering a different question, "how do I use the CLI
part."

A current screenshot is a required element, not decoration: it is the fastest
answer to "is this what I want".

## Section rules

**✨ Features** — bullets, bold lead-in, one line each. At Tier B the bold
lead-in is a link into `docs/`:

```markdown
- [**Typed arguments**](docs/arguments.md): methods receive type-cast values, no manual request reading
```

This makes the feature list double as a second navigation layer, which is why it
can afford to sit above Installation.

**🔥 Installation** — `### Requirements` first, then one subsection per method.
Bare H3s, no emoji. Prerequisites that will otherwise cause a confusing failure
go in a `> [!IMPORTANT]` admonition, not a footnote.

CLI tools are the exception and carry no `### Requirements`: they usually have
one install method and a handful of runtime prerequisites, so the admonition
alone carries them and a two-line H3 above a one-line H3 is ceremony. Every other
archetype keeps the subsection.

**🚀 Quick start** — the shortest path from installed to working. One block of
code, one sentence of result. Every option, alternative and caveat belongs
elsewhere; the point of this section is that it cannot fail.

Never collapse this block behind an accordion. The richer variant may follow in
one — see `code-examples.md` — but the minimal path stays visible.

**📚 Documentation** — two-column table:

```markdown
| Topic | What's inside |
|-------|---------------|
| [Usage](docs/usage.md) | The `#[Route]` attribute, requirements, typed arguments |
| [Caching](docs/caching.md) | Opt-in response caching and tag-based invalidation |
```

The second column earns its keep — it is the difference between a table of
contents and an index. Write it as what the reader will find, not as a restated
title.

**Admonitions** — GitHub syntax (`> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`,
`> [!WARNING]`), never bold-text-as-warning. Use sparingly; three per README is
already a lot, and a page of admonitions reads as a page of shouting.

## What does not belong in a README

These have dedicated files. Linking to them is right; inlining them is not.

- Licence text → `LICENSE`
- Contribution process → `CONTRIBUTING.md`
- Version history → `CHANGELOG.md`
- Code of conduct → `CODE_OF_CONDUCT.md`
- Agent instructions → `AGENTS.md` / `CLAUDE.md` / `SKILL.md`

Every template links `CONTRIBUTING.md`, so it has to exist. It holds the things a
contributor needs before their first pull request and nothing else: how to get
the project running locally, how to run the tests and the linters, the commit
message convention, and what happens to their branch after review. It is not a
second Installation section, and it is not where the coding standard is restated
if a linter already enforces it.

`CHANGELOG.md` is the one file where "generated" beats "written". Derive it from
conventional commits or from release notes rather than hand-editing, keep newest
first, and keep the version headings linkable so an issue can point at a release.
The markdownlint config in `assets/` ignores it for exactly this reason.

Also out: roadmaps (they rot fastest of anything in a repository), and
comparison tables against competitors unless the comparison is genuinely about
choosing the right tool — in which case it is a `docs/comparison.md` page and
should be written so the competitor's maintainer would call it fair.
