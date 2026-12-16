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

## Tiers and growth

A chapter starts as a file. When it passes about 150 lines (accordions not
counted), it gains subpages in a directory of the same name, and the chapter
file stays as their overview:

```text
docs/reference.md                 overview: one table row per subpage
docs/reference/attributes.md
docs/reference/commands.md
```

The chapter file is never replaced by `docs/<chapter>/README.md`: links and
anchors to `docs/reference.md` from issues, READMEs and other repositories keep
working while the chapter grows.

Subpages are named after what they document (`attributes.md`, `commands.md`,
`site-settings.md`, `v1-to-v2.md`), never `advanced.md`, `misc.md` or
`part-2.md`. Two levels are the rule.

### A third level

A subpage that passes about 150 lines itself follows the same growth rule as a
chapter: it keeps its file as an overview and gains a directory of the same
name. Three levels are the maximum.

```text
docs/reference.md                      chapter overview: one row per subpage
docs/reference/attributes.md           subpage and overview of its own pages
docs/reference/attributes/endpoints.md
docs/reference/attributes/parameters.md
```

The subpage is never replaced by `attributes/README.md`, for the same reason as
a chapter. Its pages are listed in it, carry a breadcrumb linking it on line 1,
and are also listed in the chapter file. Do not add the level to avoid a long
file name: a flat `attributes-endpoints.md` next to `commands.md` is fine until
the group passes 150 lines.

A page between 40 and 150 lines is the target. Under 40, ask whether it belongs
in its neighbour.

## Names

Lowercase kebab-case for everything under `docs/`: `site-settings.md`,
`v1-to-v2.md`. Uppercase is reserved for root conventions (`README`, `LICENSE`,
`CONTRIBUTING`, `CHANGELOG`, `AGENTS`, `SECURITY`).

## Navigation

The structure is only as good as the way back out of it.

- **Index:** `docs/README.md` has one table: chapter and what is inside. At tier
  L, a chapter's row names its subpages in the second column.
- **Chapter overview:** a tier-L chapter file opens with one sentence, then a
  table of its subpages: page and what is inside.
- **Breadcrumb:** line 1 of every subpage, linking every level:
  `[Docs](../README.md) › [Reference](../reference.md) › Commands`. Chapter files
  need none. Subpages under `docs/development/` start from Contributing:
  `[Contributing](../../CONTRIBUTING.md) › Releasing`.
- **See also:** at most three links at the end of a page, crossing kinds where
  it helps (task → reference → explanation). Optional; never a list of every
  sibling.
- **Anchors:** every option, command and attribute gets its own heading, so
  issues and the README can link straight to it: an H2 on a subpage
  (`reference/commands.md#routingdebug`), an H3 under a group H2 such as
  `## Console commands` while the chapter is still one file.
- **From the README:** feature bullets link into their chapter or subpage; the
  📚 Documentation section shows the chapter table.

An index row says what the reader will find, not a restated title:

```markdown
| Chapter | What's inside |
| --- | --- |
| [Usage](usage.md) | Declaring a route, typed arguments, URL generation |
| [Reference](reference.md) | All 10 attributes, the four console commands, events |
```

## Images and examples

Images live in `docs/images/`, also those used by the README. Runnable examples
longer than ~20 lines live in `examples/` at the repository root, where CI can
run them.

## TYPO3 extensions and docs.typo3.org

Markdown on docs.typo3.org needs `Documentation/Index.md` and CamelCase names,
which contradicts this catalog. Keep extensions on `docs/` and GitHub. An
extension that already publishes RST to docs.typo3.org keeps it, links to it
from the README, and does not maintain `docs/` in parallel.
