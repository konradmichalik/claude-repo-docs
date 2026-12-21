# The chapter catalog

The same chapter has the same name in every repository, so a reader who knows
one repository finds `configuration` in the next one without looking.

## Chapters

In this order, wherever chapters are listed:

| Chapter | Kind | Holds | Not here |
| --- | --- | --- | --- |
| `usage` | How-to | One section per task: numbered steps, one result | Option lists (→ `configuration`) |
| `configuration` | Reference | Every setting: extension settings, site settings, TypoScript, YAML, env | How to achieve a goal (→ `usage`) |
| `reference` | Reference | Attributes, console commands, events, PHP API, output formats | Narrative |
| `extending` | How-to for developers | Interfaces to implement, events to listen to, with a minimal example each | The event list itself (→ `reference`) |
| `migration` | How-to | One section per breaking change, before and after | Changelog entries |
| `background` | Explanation | How it works, limitations, comparison, performance | Design rationale (→ concepts) |

The tie-breaker between `reference` and `extending`: what the reader *calls or
sets* is reference; what the reader *implements or subscribes to* is extending.
An event is listed in `reference/events`, and "write a listener" is in
`extending`.

Allowed at the top of `docs/`, and nothing else:

```text
docs/
├── README.md            index, always present at tier M/L
├── usage.md             chapter files, only the ones needed
├── configuration.md
├── reference.md
├── extending.md
├── migration.md
├── background.md
├── <chapter>/           tier L subpages of a chapter
├── development/         development layer overflow
├── images/              all images, README included
└── .concepts/           maintainer concepts, never linked
```

A VitePress site may add `docs/.vitepress/` and `docs/public/`.

## Growth, names and navigation

How chapters grow into subpages, how files are named, how readers navigate,
and where images and long examples live: `shared/references/growth.md`.

## TYPO3 extensions and docs.typo3.org

Markdown on docs.typo3.org needs `Documentation/Index.md` and CamelCase names,
which contradicts this catalog. Keep extensions on `docs/` and GitHub. An
extension that already publishes RST to docs.typo3.org keeps it, links to it
from the README, and does not maintain `docs/` in parallel.
