# Page patterns

A handful of shapes cover nearly every page. Readers learn them once and then
scan instead of read. Templates for each live in `assets/templates/pages/`.

## Every page

- **H1 names the artifact**, not the category: ``# Console commands``, ``#
  Attributes``, ``# Upgrade from 2.x to 3.x``.
- **One sentence of purpose**, then the first code block or table.
- **No paragraph over three sentences.** Prose describing five things in a row
  is a table that has not been drawn yet.
- **One kind per page:** how-to, reference or explanation.
- **Example before explanation** wherever there is a choice.
- **Heading levels:** the patterns below show one H2 per item, as on a tier-L
  subpage. In a tier-M chapter file that holds several groups (`reference.md`
  with attributes and commands), each group is an H2 and each item an H3.

## Quick start (README)

The shortest path from installed to working. One code block, one sentence
naming the result. Never collapsed. A richer variant may follow in an accordion.

````markdown
## 🚀 Quick start

```php
#[Route(path: '/api/courses/{id}', name: 'course_show')]
public function show(int $id): ResponseInterface
{
    return new JsonResponse(['id' => $id]);
}
```

`GET /api/courses/42` now returns the controller's JSON.

<details>
<summary>The same route with caching and rate limiting</summary>

…

</details>
````

## Task (`usage`, `extending`, `migration`)

One H2 per task, named as the outcome. Numbered steps, one result sentence.

````markdown
## Cache a route's response

1. Add `#[Cache]` next to the `#[Route]`:

    ```php
    #[Cache(lifetime: 3600, tags: ['tx_courses_domain_model_course'])]
    ```

1. Clear the cache once so the route is recompiled.

The second request is now served from the cache, marked by `X-Cache: HIT`.
````

## Configuration option (`configuration`)

A summary table first, so the page is scannable, then one H2 per option with
an example. Six or more options: keep the table, then one H2 per option.

````markdown
| Setting | Type | Default | Effect |
| --- | --- | --- | --- |
| [`exclusivePrefixes`](#exclusiveprefixes) | string, comma-separated | empty | Answer unmatched paths under these prefixes with a JSON 404 |

## `exclusivePrefixes`

```php
$GLOBALS['TYPO3_CONF_VARS']['EXTENSIONS']['typo3_routing']['exclusivePrefixes'] = '/api/';
```

`GET /api/unknown` now returns a JSON 404 instead of the page-not-found page.
````

Format variants of the same setting (YAML, PHP, env) go into one accordion per
page after the last option, not one per option.

## Console command (`reference/commands`)

One H2 per command, named exactly as typed. Synopsis first, then an options
table, then an example. Short output stays visible; long output, JSON output
and verbose variants go into an accordion.

````markdown
## `routing:debug`

Lists every route and audits its protection.

```bash
vendor/bin/typo3 routing:debug [--unprotected] [--format=table|json]
```

| Option | Effect |
| --- | --- |
| `--unprotected` | Only routes without `#[Authenticate]` |
| `--format` | `table` (default) or `json` |

```bash
vendor/bin/typo3 routing:debug --unprotected
```

<details>
<summary>Example output as table and as JSON</summary>

```text
 Name          Path                 Methods  Auth
 course_show   /api/courses/{id}    GET      –
```

```json
[{"name": "course_show", "path": "/api/courses/{id}", "methods": ["GET"], "auth": null}]
```

</details>
````

## Attribute (`reference/attributes`)

An overview table of all attributes with anchor links first, then one H2 per
attribute: signature, parameter table, minimal example, a "See also" link to
the task that uses it. Past roughly twelve attributes, split into subpages by
group (connection, HTTP verbs, parameters, resilience, caching). The subpage
`reference/attributes.md` keeps the overview table and the group pages go into
`reference/attributes/`, see the third level in `shared/references/growth.md`.

````markdown
| Attribute | Target | Purpose |
| --- | --- | --- |
| [`#[Route]`](#route) | method, class | Path, methods, name |
| [`#[Cache]`](#cache) | method | Cache the response |

## `#[Cache]`

```php
#[Cache(lifetime: 3600, tags: ['tx_courses_domain_model_course'])]
```

| Parameter | Type | Default | Meaning |
| --- | --- | --- | --- |
| `lifetime` | `int` | `86400` | Seconds |
| `tags` | `list<string>` | `[]` | Cache tags that invalidate the entry |

See also: [Cache a route's response](../usage.md#cache-a-routes-response)
````

Events (`reference/events`) follow the same shape: one H2 per event class,
when it fires, what a listener may change, a minimal listener.

## Migration (`migration`)

One H2 per breaking change. If Rector or a command does it automatically, that
comes first. One sentence of why, then before and after.

````markdown
## `eID` script becomes a route

No automatic migration exists for this one. By hand:

Before:

```php
$GLOBALS['TYPO3_CONF_VARS']['FE']['eID_include']['course_count'] = CountController::class . '::count';
```

After:

```php
#[Route(path: '/api/course-search/count', name: 'course_search_count')]
public function count(): ResponseInterface { … }
```
````

At tier L each upgrade gets its own subpage: `migration/v2-to-v3.md`.

## Accordions

Collapse the optional half, never the necessary one.

| Collapse | Keep visible |
| --- | --- |
| The full version after a minimal example | The Quick start and anything needed for first success |
| Long output (over ~15 lines), JSON and verbose variants | Names of options, commands and attributes: find-in-page does not reach into a closed accordion |
| Format variants (YAML, PHP, env) | Warnings and breaking changes |
| Platform variants (DDEV or native, Composer or TER) | Anything under ~8 lines |

At most three or four per page. The summary says what is inside: "Example
output as table and as JSON", never "Click to expand" or "Details".

Syntax traps, all of which break rendering silently:

````markdown
<details>
<summary>What is inside, stated concretely</summary>

```php
// blank line after </summary> is required
```

</details>
````

1. A blank line after `</summary>`.
1. A blank line before `</details>`.
1. No blank line between `<details>` and `<summary>`.

## Examples

- Real names from a plausible project (`CourseSearchController`,
  `tx_courses_domain_model_course`), never `foo` or `MyClass`.
- One concept per example. Complete enough to run: imports, namespace,
  interface. Elide with `// …` only where the reader does not need it.
- A sentence after the block naming the result.
- Always tag the language. No `$` prompt in shell blocks unless output is
  interleaved.
- Examples over ~20 lines, or ones a reader copies wholesale, live in
  `examples/` at the root, where CI can run them.
