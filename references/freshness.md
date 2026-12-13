# Freshness verification

Every claim that restates something the code decides is checked against the
code. Sorted by what a wrong answer costs the reader. `scripts/check-docs`
covers the mechanical parts (structure, internal links, coverage); the rest
needs reading.

| # | Claim | Source of truth | Check |
| --- | --- | --- | --- |
| 1 | Versions in Requirements and badges | `composer.json` `require`, `package.json` `engines`, `Package.swift` | Same versions; hand-written version badges replaced by manifest-derived ones |
| 2 | Commands and flags | `#[AsCommand]`, `configure()`, captured `--help` | Both directions: documented and removed is a lie, existing and undocumented is a gap |
| 3 | Configuration keys, types, defaults | `ext_conf_template.txt`, settings definitions, config DTO, JSON schema | Both directions |
| 4 | Install commands | Package name in the manifest | `composer require …` matches |
| 5 | Badge targets | `.github/workflows/` | Every referenced workflow file exists, branch matches |
| 6 | Indexes | Files under `docs/` | Every page indexed, every index row resolves |
| 7 | Links and anchors | The files and headings | Internal by `check-docs`; external by `lychee` on a schedule |
| 8 | Code examples, including inside accordions | The classes, methods and namespaces they use | Every name still exists |
| 9 | Screenshots | UI changes since the screenshot | Flag, not fail |
| 10 | Migration | Breaking changes since the last major | A section per breaking change |

## The reader test

Give the README alone, without repository access, to a fresh agent and have it
install, configure and reach first success. Every point where it has to guess is
a gap no check above finds, because whoever wrote the README already knew the
answer.

## Reporting

Findings with a source reference, never prose:

```text
STALE   README.md:47      Requirements say TYPO3 12.4, composer.json requires ^13.4 || ^14.0
MISSING docs/reference.md routing:openapi exists (Classes/Command/OpenApiCommand.php), undocumented
DEAD    README.md:112     docs/PERFORMANCE.md not found (renamed to background.md?)
OK      README.md:22      composer require konradmichalik/typo3-routing matches the manifest
```
