# Code examples

Table of contents:

- [Where examples are mandatory](#where-examples-are-mandatory)
- [Anatomy of a good example](#anatomy-of-a-good-example)
- [Progressive disclosure: minimal visible, full collapsed](#progressive-disclosure-minimal-visible-full-collapsed)
- [When to use an accordion](#when-to-use-an-accordion)
- [When never to use one](#when-never-to-use-one)
- [Accordion syntax and its traps](#accordion-syntax-and-its-traps)
- [Multi-format variants](#multi-format-variants)
- [Many options of the same shape](#many-options-of-the-same-shape)
- [Executable examples](#executable-examples)

## Where examples are mandatory

An example answers in three lines what a paragraph answers in ten, and it
answers it in a form the reader can paste. Treat a missing example as a gap, not
a stylistic choice.

Every one of these gets at least one:

| Documented thing | Example shows |
| --- | --- |
| Each feature bullet linked into `docs/` | the feature in use, on its own page |
| Each CLI command | a full invocation with realistic arguments |
| Each non-trivial flag | an invocation where that flag matters |
| Each configuration option | a snippet in every format the project accepts |
| Each public API entry point | a working call with its result |
| Each extension point, event, hook | a complete listener or implementation |
| Each error or exit code worth documenting | what triggers it |

The inverse is also a rule: an example that documents nothing — a `foo`/`bar`
placeholder demonstrating syntax the reader already knows — is noise. Remove it
rather than leaving it as filler.

## Anatomy of a good example

**Real, not placeholder.** `CourseSearchController`, `tx_courses_domain_model_course`,
`--reviewer coderabbitai` — names from a plausible project beat `MyClass` and
`myOption`, because the reader is trying to map the example onto their own
situation and concrete names give them something to map.

**Minimal.** One concept per example. If it demonstrates routing *and* caching
*and* validation, split it, or show the minimal version and put the combined one
behind an accordion.

**Complete enough to run.** Include the imports, the namespace, the required
interface. A snippet that fails on paste because a `use` statement was trimmed
costs more than the lines it saved. Elide with `// …` only in regions the reader
does not need.

**Result named.** One sentence after the block saying what happened: "That's it:
`GET /api/course-search/count` now returns your JSON." Without it the reader has
to infer success criteria.

**Language tagged.** Always. Untagged blocks lose highlighting and tell tooling
nothing.

## Progressive disclosure: minimal visible, full collapsed

The default shape for anything with a simple case and a complete case:

````markdown
```php
#[Route(path: '/api/courses/{id}', name: 'course_show')]
public function show(int $id): ResponseInterface
{
    return new JsonResponse(['id' => $id]);
}
```

<details>
<summary>Full example with caching, rate limiting and typed arguments</summary>

```php
#[Route(path: '/api/courses/{id}', name: 'course_show', requirements: ['id' => Requirement::DIGITS])]
#[Cache(lifetime: 3600, tags: ['tx_courses_domain_model_course'])]
#[RateLimit(limit: 60, interval: '1 minute')]
public function show(int $id, int $page = 1): ResponseInterface
{
    // …
}
```

</details>
````

The reader who wants the simple thing is not made to scroll past the complex
one; the reader who wants everything gets it in one click. This is the pattern
that earns accordions their place.

## When to use an accordion

- **The full version of a minimal example**, as above
- **Multi-format variants** of the same configuration — one `<details>` per
  format (see below)
- **Long output samples** — JSON responses, log excerpts, command output over
  ~15 lines
- **Platform or environment variants** — macOS versus Linux, Composer versus
  TER, DDEV versus native
- **Migration snippets** for a version most readers have already left behind
- **Troubleshooting detail** — the diagnostic commands under a symptom

The common thread: content that is genuinely optional for the reader in front of
you, but essential for a minority. That is exactly what a disclosure widget is
for.

## When never to use one

- **The Quick start block.** It is the one thing that must work without a click.
- **Anything required for first success.** If a reader cannot install or
  configure without opening it, it is not optional.
- **Short blocks.** Under about eight lines, the accordion costs more attention
  than the block does.
- **Content a reader will search for.** In most browsers, find-in-page does not
  reach text inside a collapsed `<details>`. Someone hunting for a flag name
  will conclude it is undocumented.
- **Anchor targets.** A heading or an anchor inside a collapsed block cannot be
  linked to reliably — deep links land on the closed summary.
- **More than three or four per page.** A page of accordions is a page that
  refuses to say what it contains, and readers stop opening them.

The search point is the one that catches people out. It is the reason reference
material — flag tables, option lists, output schemas — stays expanded even when
it is long, and only the *examples* attached to it collapse.

## Accordion syntax and its traps

````markdown
<details>
<summary>What is inside, stated concretely</summary>

```php
// blank line above this block is required
```

</details>
````

Three mechanical rules, all of which produce silently broken rendering when
violated:

1. **Blank line after `</summary>`.** Without it, GitHub does not parse the
   contents as Markdown and the fenced block renders as literal text.
1. **Blank line before `</details>`.** Same failure mode at the other end.
1. **No blank line between `<details>` and `<summary>`.**

The summary text is a promise about the contents. "Full example with caching,
rate limiting and typed arguments" tells the reader whether to click; "Click to
expand", "More", and "Details" tell them nothing and train them to ignore
accordions everywhere else in the document.

Add `open` when the collapsed state is the exception rather than the rule:
`<details open>`.

## Multi-format variants

When one thing is expressible in several formats — CLI, JSON, YAML, PHP,
environment variable — show all of them, never just the one you happen to use.

**Tier B**, one accordion per option, holding every alternate format together,
primary format expanded:

````markdown
```bash
./cache-warmup.phar -s sort-by-priority
```

<details>
<summary>Same option as JSON, YAML, PHP and environment variable</summary>

```json
{ "strategy": "sort-by-priority" }
```

```yaml
strategy: sort-by-priority
```

```php
$config->setStrategy(new SortByPriorityStrategy());
```

```bash
CACHE_WARMUP_STRATEGY=sort-by-priority
```

</details>
````

**Tier C**, the site generator's tab component, which is strictly better: no
click, no search problem, and the reader's chosen format persists across pages.

The accordion is the Tier B substitute for tabs, not a design in its own right.
When a project moves to Tier C, these become tab groups.

### Many options of the same shape

One accordion per option stops working past three or four options — it
collides head-on with "more than three or four accordions per page reads as a
page that refuses to say what it contains." A reference page with a dozen
options can't have a dozen accordions.

Consolidate instead: keep the primary-format example inline and uncollapsed
under every option, as always, and move the bundled alternate formats into one
accordion for the whole page, placed after the last option. A JSON config file
or an environment-variable block is naturally a single artifact covering every
option at once anyway — pretending each option ships its own is the fiction,
not the consolidation.

````markdown
<details>
<summary>All options as a single crawler.config.json file and as environment variables</summary>

```json
{ "strategy": "sort-by-priority", "concurrency": 10, "timeout": 10000 }
```

```bash
export CRAWLER_STRATEGY=sort-by-priority
export CRAWLER_CONCURRENCY=10
export CRAWLER_TIMEOUT=10000
```

</details>
````

## Executable examples

Examples over roughly 20 lines, and any example a reader is likely to copy
wholesale, belong in `examples/` at the repository root as real files:

```text
examples/
├── minimal-route.php
├── cached-route.php
└── README.md
```

The documentation then links to them, or includes them at build time if the
generator supports it.

Two things this buys: the files can be run in CI, so an example cannot silently
stop working; and the reader gets a file rather than a fragment. It costs a test
per example, which is the cheapest documentation insurance available — every
other freshness check finds drift after the fact, this one prevents the category.

Note for TYPO3 extension documentation: the `literalinclude` directive pulls a
file into the rendered page, but the TYPO3 renderer ignores its line-selection
options (`:lines:`, `:start-after:`, `:end-before:`) and silently renders the
whole file. Keep example files small enough to include entirely.
