# Growth, names and navigation

Shared by every docs skill in this repository. The chapter names come from
the skill's own catalog.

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
