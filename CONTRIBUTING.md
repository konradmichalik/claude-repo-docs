# Contributing

## Getting set up

There is nothing to build. The skill is Markdown plus one Python script without
dependencies. Lint both:

```bash
npx markdownlint-cli2 "**/*.md" "#node_modules" "#vendor" --config assets/.markdownlint-cli2.jsonc
python3 -m py_compile scripts/check-docs
```

Changes to `scripts/check-docs` are tested against at least one real repository
that follows the standard and one that does not, before and after.

Run it before opening a pull request. The repository is linted by its own house
config, and a change that breaks it will be caught.

## Changing a rule

Rules in this skill are behavioural guidance for an agent, so they are changed
the way test-covered code is changed, not the way prose is edited:

1. Add or pick an eval case under `evals/` that exercises the behaviour.
1. Run it without your change and record what actually happens.
1. Make the change.
1. Run it again and show that the behaviour moved.

A rule that has never been observed failing is a rule nobody can tell is
working. "It reads better" is not a reason to add one.

## What has to stay consistent

Three things are cross-referenced in several files at once, and changing one
copy is the most common way to break this repository:

- The **section vocabulary** in `SKILL.md` is a closed set. Adding or
  repurposing a glyph means updating every template in `assets/templates/`.
- The **skeleton** in `references/readme.md` fixes section order. Templates must
  match it, including which sections count as the archetype-specific middle.
- The **chapter catalog** in `references/catalog.md` is closed too, and
  `scripts/check-docs` enforces it. A chapter change touches the script, the
  page templates and the evals.

## The skill's name

`repo-docs` is the install-path identifier (`~/.claude/skills/repo-docs/`) and it
appears in `install.sh`, the README and the eval suite. It stays as it is, and it
stays distinct from the repository name `claude-docs-skills`, which follows the
sibling repositories (`claude-code-toolkit`, `claude-issue-tracker`,
`claude-writing-skills`) rather than describing the one skill it holds.

That also settles the overlap question. A toolkit that already has its own
README skill should drop it rather than run both, because two closed section
vocabularies in one session mean whichever triggers first wins, and the house
standard stops being one standard.

## Commit messages

Conventional commits: `<type>: <description>`, where type is one of `feat`,
`fix`, `refactor`, `docs`, `test`, `chore`. Describe the change, not what
prompted it.
