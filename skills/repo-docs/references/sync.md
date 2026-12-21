# Sync mode

Before a pull request: which documentation does this change make wrong or
incomplete? Triggered by the line in `AGENTS.md`, or when the user asks.

## 1. Read the diff

Against the base branch: `git diff --name-status origin/main...HEAD`, plus the
content of changed files where the signal below needs it.

## 2. Map changes to pages

| Change in the diff | Check |
| --- | --- |
| `Classes/Attribute/*`, `src/Attribute/*`: new, changed or removed parameter | `reference` attributes entry |
| `#[AsCommand]`, `configure()`, `Configuration/Services.yaml` command tags | `reference` commands entry and its example output |
| `ext_conf_template.txt`, `Configuration/Sets/*/settings.definitions.yaml`, config DTOs, JSON schema | `configuration` |
| New PSR-14 event class, `dispatch(` of a new event | `reference` events and `extending` |
| Interface or extension point added or changed | `extending` |
| Public class, method, option or command removed or renamed | `migration` section for the next major |
| `composer.json` `require` changes PHP or TYPO3 versions | README Requirements and badges |
| New feature without any of the above | README feature bullet, `usage` task |
| Dev tooling, CI, scripts | `CONTRIBUTING.md`, `AGENTS.md` |

## 3. Report

A short list, one line per affected page, with the reason from the diff:

```text
UPDATE  docs/reference/attributes.md   #[Cache] gained parameter `staleWhileRevalidate` (Classes/Attribute/Cache.php)
ADD     docs/migration.md              RouteMatcher::match() removed (breaking, next major)
OK      docs/configuration.md          no settings changed
```

Then ask whether to write the updates, and write them in Write mode. If nothing
is affected, say so in one line.

## Rules

- Sync reports first, like Review. It writes only after the user agrees.
- A change that alters behaviour but touches no documentation is a finding, not
  a pass.
- Run `scripts/check-docs` after writing. Its coverage warnings catch attributes,
  commands and settings that exist in code but in no page.
