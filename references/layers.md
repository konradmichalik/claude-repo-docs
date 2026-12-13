# Documentation layers

Every repository has three layers. Each has one reader, one entry point and one
place. Mixing them is the most common reason documentation feels unfocused: a
user page that explains the CI matrix, a README that links to a design spec.

| Layer | Reader | Entry point | Lives in |
| --- | --- | --- | --- |
| Usage | Everyone who installs or integrates the package | `README.md` | `README.md`, `docs/` |
| Development | Contributors and coding agents | `CONTRIBUTING.md` | `CONTRIBUTING.md`, `docs/development/`, `AGENTS.md` |
| Concepts | The maintainer | none | `docs/.concepts/` |

## The linking rule

A layer may link to a layer *above* it in this list, never below:

- Usage links to usage only, and to `CONTRIBUTING.md` from the README's
  Contributing section.
- Development links to usage and development.
- Concepts link anywhere. Nothing links to concepts.

`scripts/check-docs` fails on any link into `docs/.concepts/` from `README.md`,
`CONTRIBUTING.md` or `docs/`.

## Usage

The layer that matters most and gets the most care. It follows the chapter
catalog (`catalog.md`) and the page patterns (`patterns.md`).

What does not belong here even when it is true: how to run the test suite, why
a design was chosen over an alternative that was never built, phase or status
notes ("Phase 5 implemented"), plans.

`background` is still usage: how it works, limitations, comparison and measured
performance are things a user needs to debug or to decide. The reasoning that
led to a design is a concept.

## Development

`CONTRIBUTING.md` is the entry point because GitHub links it on every new issue
and pull request. It follows a fixed skeleton (`contributing.md`). When it
passes about 150 lines, its optional sections move to `docs/development/` and
`CONTRIBUTING.md` becomes their index. `docs/README.md` does not list them.

Binding rules for contributors belong here too, for example UI design rules a
backend module must follow.

`AGENTS.md` is the agent's view of this layer. Agents read it automatically and
do not follow links reliably, so it keeps the essential commands in short form
even though `CONTRIBUTING.md` explains them. Everything else it needs:

- Conventions that differ from the usual
- What the agent must not do
- The line: "When behaviour changes, update the affected `docs/` pages and the
  README in the same pull request. Run the repo-docs skill in Sync mode before
  opening it."

It holds no directory tree and no architecture overview: in the ETH Zurich
evaluation of AGENTS.md files (2026), such overviews did not help agents find
the relevant files faster, while every extra line costs tokens on every turn.

## Concepts

Working material for the maintainer: specs, plans, decisions, drafts, ideas.
They live in `docs/.concepts/`, which keeps them in the repository and its
history but outside every reader's path. Rules and lifecycle: `concepts.md`.

`docs/` must be `export-ignore` in `.gitattributes`, or concepts ship inside the
package:

```gitattributes
/docs export-ignore
```
