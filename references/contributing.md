# CONTRIBUTING.md

The entry point of the development layer. GitHub links it from every new issue
and pull request, so it is where a contributor lands first.

## Skeleton

H2s in this order. Leave out what does not apply; add project sections only in
the marked slot.

| H2 | Holds |
| --- | --- |
| `Requirements` | Tools to install: PHP, Composer, DDEV, Node |
| `Preparation` | Clone, install dependencies, start the environment |
| `Run linters` | The lint and fix commands |
| `Run static code analysis` | PHPStan and similar |
| `Run migrations` | Rector, if configured |
| `Run tests` | Unit, functional, coverage |
| `TYPO3 Setup` | TYPO3 extensions only: local instances per version |
| project sections | E.g. `Performance benchmark`, `Releasing`, `Design rules` |
| `Submit a pull request` | Branch, commit convention, what CI checks, the documentation rule |

`scripts/check-docs` warns when the known headings appear out of this order or
`Submit a pull request` is not last.

## Rules

- **Commands, not prose.** Each section is one sentence and a code block.
- **Nothing a linter enforces is restated.** Link the config instead.
- **No second installation guide.** How to *use* the package lives in the README.
- **The documentation rule** sits in `Submit a pull request`: "When behaviour
  changes, update the affected documentation in the same pull request."
- **Over ~150 lines,** project sections move to `docs/development/<topic>.md`
  and `CONTRIBUTING.md` lists them in a table. Those pages start with the
  breadcrumb `[Contributing](../../CONTRIBUTING.md) › <Topic>`.

Templates: `assets/templates/contributing/`.

## Pull request template

The repository's `.github/pull_request_template.md` carries one documentation
line, so the question is asked on every pull request:

```markdown
- [ ] Documentation: affected pages updated, or nothing user-facing changed
```
