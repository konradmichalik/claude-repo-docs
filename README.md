# repo-docs

A Claude Code skill that encodes one house standard for repository
documentation, so that a set of repositories reads as if one person wrote them.

Style guides say "be clear", templates give a shape without reasons, and neither
tells an agent where a console command reference goes or when a page should
split. This skill makes those decisions mechanical: three layers with one entry
point each, seven chapters with fixed names, tiers derived from size, fixed
patterns for commands, attributes, configuration and migrations, and a checker
that the skill and CI share.

## ✨ Features

- **Three layers**: usage (README, `docs/`), development (`CONTRIBUTING.md`) and
  maintainer concepts (`docs/.concepts/`), never linked into each other
- **Fixed chapter catalog**: `usage`, `configuration`, `reference`, `extending`,
  `migration`, `background`, growing from one file to subpages without breaking
  links
- **Page patterns**: Quick start, task, configuration option, console command
  with output in an accordion, attribute reference, migration before and after
- **Five modes**: Write, Review (changes nothing), Migrate (mapping first),
  Sync (which pages a diff makes wrong), Concept (start and close a concept)
- **`scripts/check-docs`**: structure, internal links and anchors, breadcrumbs,
  concept links, `export-ignore`, lengths, `CONTRIBUTING.md` order, and coverage
  of attributes, commands and settings, as text or GitHub annotations.
  `--profile project` checks the project catalog instead (`overview`,
  `glossary`, `areas`, `integrations`, `operations`, `development`), for
  application and website repositories

## 🔥 Installation

### Requirements

- Claude Code
- Python 3.9 or higher for `scripts/check-docs`

### Script

```bash
git clone git@github.com:konradmichalik/claude-repo-docs.git
cd claude-repo-docs
./install.sh        # installs to ~/.claude/skills/repo-docs/
./install.sh -f     # replace an existing installation
```

## 🚀 Quick start

Ask for documentation work in any repository and the skill triggers on its own:

```text
Have a look at the docs in this repository, is everything still up to date?
```

You get a findings table with file and line references, ordered by what each
problem costs a reader, and a fix list. Nothing is changed until you say so.

The checker also runs on its own:

```bash
~/.claude/skills/repo-docs/scripts/check-docs path/to/repository --warn-only
```

<details>
<summary>Example output for a repository before migration</summary>

```text
ERROR   .gitattributes:1  '/docs export-ignore' missing in .gitattributes; docs/ and its concepts would ship with the package
ERROR   docs/cli-commands.md:1  'cli-commands.md' is not a catalog chapter; move its content into one of: usage, configuration, reference, extending, migration, background
WARNING Configuration/Services.yaml:1  console command 'file-sync:fetch' has no heading in the usage documentation

2 error(s), 1 warning(s)
```

</details>

## 📖 How it works

`SKILL.md` holds the model on one screen: layers, catalog, tiers, modes and the
README vocabulary. The files in `references/` hold the detail for each step and
mode and are read on demand, `shared/references/` the rules every docs skill in
this repository shares. `assets/templates/` has starting points for
READMEs, every page pattern, `CONTRIBUTING.md`, concepts and the pull request
template. In CI the checker and markdownlint run through the `docs.yml`
workflow in
[`reusable-github-actions`](https://github.com/konradmichalik/reusable-github-actions),
which takes both from this repository at a pinned commit.

## 🧑‍💻 Contributing

Please have a look at [`CONTRIBUTING.md`](CONTRIBUTING.md).

## ⭐ License

This project is licensed under [GNU General Public License 3.0 (or later)](LICENSE).
