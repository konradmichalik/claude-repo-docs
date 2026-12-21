# AGENTS.md

## Project overview

This repository is the source of a single Claude Code skill named `repo-docs`: a house standard for repository documentation (three layers, a fixed chapter catalog, page patterns, README vocabulary, freshness verification) plus `scripts/check-docs`, the checker the skill and CI share. The product is `skills/repo-docs/`, the shared references and templates it points to, and that script.

The repository is named `claude-repo-docs` after the skill it holds, `repo-docs`. The skill name is the install-path identifier (`~/.claude/skills/repo-docs/`), appears in `install.sh`, the README and the evals, and must not change.

## Structure

- `.claude-plugin/plugin.json`: plugin manifest, so `claude plugin eval` finds the skills under `skills/`
- `skills/repo-docs/SKILL.md`: the model on one screen (layers, catalog, tiers, modes), the Write steps and the README vocabulary
- `skills/repo-docs/references/`: loaded on demand. Model: `layers.md`, `catalog.md`, `patterns.md`, `readme.md`, `contributing.md`, `style.md`, `freshness.md`. Modes: `migrate.md`, `sync.md`, `concepts.md`
- `skills/repo-docs/assets/templates/`: READMEs per archetype, `pages/` per page pattern, `contributing/`, `concept.md`, `pull_request_template.md`
- `shared/references/`: rules every docs skill here shares, `growth.md` (growth, names, navigation) and `style.md` (everything but the language rule)
- `scripts/check-docs`: Python 3 checker without dependencies; its rules mirror `catalog.md`, `layers.md` and `contributing.md`. `--profile package` (default) and `--profile project` select a `Profile` record in `PROFILES`: chapters, special directories and which checks run are data, not branches in the checks
- `assets/.markdownlint-cli2.jsonc`: house lint config, also run against this repository
- `skills/repo-docs/{shared,scripts,assets/.markdownlint-cli2.jsonc}`: symlinks to the root copies, so a skill reads every path relative to its own directory. `scripts/check-docs` and the lint config stay at the root because the CI workflow calls them by path
- `evals/<case-name>/`: 11 eval cases with `prompt.md` and graders, some with `case.yaml` and `scaffold.sh`
- `install.sh`: copies each `skills/<name>/` into `~/.claude/skills/<name>/` with `cp -RL`, so the install holds real files instead of symlinks. It refuses to overwrite an existing install unless passed `-f`, which removes the old directory first
- `CONTRIBUTING.md`: contribution rules

## Development commands

There is nothing to build.

```bash
./install.sh       # install the skills locally
./install.sh -f    # replace an existing install
```

## Testing

```bash
claude plugin eval . --runs 3 --scaffold --allow-tools Write Edit Bash --no-publish
```

Each case grants its tools in `allowed_tools` in `prompt.md`, at least `Read`: runs use `dontAsk` mode, and without it the skill cannot read its own `references/`. Write, Edit and Bash also need `--allow-tools`. Cases that refer to existing files build them in `scaffold.sh`, referenced from `case.yaml`, so they need `--scaffold`. A run that reports a file as missing or a read as denied tests the setup, not the skill.

Rules are behavioural guidance for an agent, so change them like tested code: pick or add an eval case, run it without the change and record what happens, make the change, run again and show the behaviour moved. Update the matching case under `evals/` whenever a change affects expected behaviour. No CI is configured.

## Code style and linting

```bash
python3 -m py_compile scripts/check-docs
scripts/check-docs path/to/a/real/repository --warn-only
scripts/check-docs path/to/a/real/project --profile project --warn-only
npx markdownlint-cli2 "**/*.md" "#node_modules" "#vendor" --config assets/.markdownlint-cli2.jsonc
```

Run it before every pull request. There is no other linter.

- Keep `SKILL.md` scannable: numbered steps, with each step's detail in its matching `references/*.md` or `shared/references/*.md` file
- A rule moves to `shared/references/` only when it applies word for word to every skill. A rule a second skill words differently stays in each skill's own `references/`
- The chapter catalog (`SKILL.md`, `references/catalog.md`) is closed, like the section vocabulary. Changing a chapter name means updating the profile's `chapters` in `PROFILES` in `scripts/check-docs`, the templates under `assets/templates/pages/` and every eval that names chapters
- Archetypes only pick the README template. An unmatched archetype falls back to the library template with a hand-written installation section instead of gaining a new archetype
- A rule that `scripts/check-docs` enforces is changed in the script and in its reference file together. Test the script against a real repository before and after. CI runs it through `docs.yml` in `konradmichalik/reusable-github-actions`, pinned to a commit of this repository: a release here is picked up there by bumping `tooling-ref`
- The section vocabulary (glyph table in `SKILL.md`) is a closed set. Adding or repurposing a glyph means updating every template in `assets/templates/`
- The skeleton in `references/readme.md` fixes section order. Templates must match it, including which sections form the archetype-specific middle
- Write mode (Steps 1 to 5) and Review mode (Step 1, then 5 and 6, report findings and change nothing) are separate. Keep the Review mode prohibition unconditional, without exceptions for changes that seem safe. Migrate and Sync report first and write only after approval

## Git workflow

- Commit format: `<type>: <description>`, with type one of feat, fix, refactor, docs, test, chore, perf, ci
- Describe the change, not what prompted it
- One commit per logical change, no co-author trailers
