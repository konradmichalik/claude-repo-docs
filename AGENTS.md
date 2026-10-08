# AGENTS.md

## Project overview

This repository is the source of a single Claude Code skill named `repo-docs`: a house standard for Markdown repository documentation (README structure, `docs/` organisation, section vocabulary, freshness verification). There is no application code. The product is `SKILL.md` plus the reference material and templates it points to.

The repository name `claude-docs-skills` is distinct from the skill name `repo-docs`. The skill name is the install-path identifier (`~/.claude/skills/repo-docs/`), appears in `install.sh`, the README and the evals, and must not change to match the repository name.

## Structure

- `SKILL.md`: entry point with the six-step workflow and the section vocabulary
- `references/`: depth for each step, loaded on demand (`readme.md`, `docs-folder.md`, `code-examples.md`, `freshness.md`, `style.md`)
- `assets/.markdownlint-cli2.jsonc`: house lint config, also run against this repository
- `assets/templates/`: starter READMEs per archetype (cli, library, macos-app, typo3-extension) and `docs-page.md`
- `evals/<case-name>/`: 7 eval cases with `prompt.md` and graders, some with `case.yaml` and `scaffold.sh`
- `install.sh`: copies `SKILL.md`, `references/` and `assets/` into `~/.claude/skills/repo-docs/`. It refuses to overwrite an existing install unless passed `-f`, which removes the old directory first
- `CONTRIBUTING.md`: contribution rules

## Development commands

There is nothing to build.

```bash
./install.sh       # install the skill locally
./install.sh -f    # replace an existing install
```

## Testing

```bash
claude plugin eval . --runs 3
```

`claude plugin eval` needs early-access enablement on the account. Without it the command prints an early-access notice and exits without running anything, which is not a passing result.

Rules are behavioural guidance for an agent, so change them like tested code: pick or add an eval case, run it without the change and record what happens, make the change, run again and show the behaviour moved. Update the matching case under `evals/` whenever a change affects expected behaviour. No CI is configured.

## Code style and linting

```bash
npx markdownlint-cli2 "**/*.md" "#node_modules" "#vendor" --config assets/.markdownlint-cli2.jsonc
```

Run it before every pull request. There is no other linter.

- Keep `SKILL.md` scannable: numbered steps, with each step's detail in its matching `references/*.md` file
- The archetype and tier model (`SKILL.md`, Step 1) is the branching logic everything hangs off. An unmatched archetype falls back to the library template with a hand-written installation section instead of gaining a new archetype. Keep templates and `references/docs-folder.md` consistent with this model
- The section vocabulary (glyph table in `SKILL.md`) is a closed set. Adding or repurposing a glyph means updating every template in `assets/templates/`
- The skeleton in `references/readme.md` fixes section order. Templates must match it, including which sections form the archetype-specific middle
- Write mode (Steps 1 to 5) and Review mode (Step 1, then 5 and 6, report findings and change nothing) are separate. Keep the Review mode prohibition unconditional, without exceptions for changes that seem safe

## Git workflow

- Commit format: `<type>: <description>`, with type one of feat, fix, refactor, docs, test, chore, perf, ci
- Describe the change, not what prompted it
- One commit per logical change, no co-author trailers
