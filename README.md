# repo-docs

A Claude Code skill that encodes one house standard for repository
documentation, so that a set of repositories reads as if one person wrote them.

Documentation guidance in the wild is either a style guide with no structure
("be clear, be concise") or a template with no reasoning, and neither survives
contact with an agent that has to decide where a reference table goes. This
skill makes both decisions mechanical: an archetype and a tier are derived from
files that already exist in the repository, and the section vocabulary is a
closed set rather than a matter of taste. The part that is not mechanical, the
question of whether the documentation is still true, gets its own verification
pass ordered by what a wrong answer costs the reader.

## ✨ Features

- **Mechanical classification**: archetype comes from the manifest, tier comes
  from six structural signals, neither is a judgement call
- **Closed section vocabulary**: a fixed emoji-to-section mapping, so the same
  concept carries the same glyph in every repository
- **Freshness verification**: ten checks comparing documentation claims against
  their source of truth in the code, ordered by reader cost
- **Review mode**: audits report findings and change nothing, so a review stays
  a review
- **Templates per archetype**: TYPO3 extension, PHP library, CLI tool, macOS
  app, plus a `docs/` page

## 🔥 Installation

### Requirements

- Claude Code

### Script

```bash
git clone git@github.com:konradmichalik/agent-skill-repo-docs.git
cd agent-skill-repo-docs
./install.sh        # installs to ~/.claude/skills/repo-docs/
./install.sh -f     # force overwrite an existing installation
```

### Manual

Or copy the files yourself:

```bash
cp -R SKILL.md references assets ~/.claude/skills/repo-docs/
```

### Package

`repo-docs.skill` is a zip archive of the same content, for installation
wherever a packaged skill is accepted.

## 🚀 Quick start

Ask for documentation work in any repository and the skill triggers on its own:

```text
Have a look at the docs in this repository, is everything still up to date?
```

You get a findings table with file and line references, ordered by what each
problem costs a reader, followed by a fix list. Nothing is rewritten until you
say so.

## 📖 How it works

Step 1 classifies the repository twice: **archetype** decides which template and
which installation instructions apply, **tier** decides whether content lives in
the README alone, in `README` plus `docs/`, or in a rendered site. Every later
step reads those two answers rather than asking again.

`SKILL.md` holds the workflow and the vocabulary. The five files in
`references/` hold the exhaustive rules and are read on demand, so a task that
only needs the glyph table does not load the accordion rules.

## 🧑‍💻 Contributing

Please have a look at [`CONTRIBUTING.md`](CONTRIBUTING.md).

## ⭐ License

This project is licensed under [GNU General Public License 3.0 (or later)](LICENSE).
