<!--
Template: a docs/ page (Tier B/C)
Filename: lowercase-kebab, named after the question the page answers.
Length: roughly 40–160 lines. Under 40, merge into a neighbour.
Over 200, split again.
-->

# {Artifact name, not category}

<!--
The H1 names the thing: "Console command `bump-version`", not "CLI".
A reader searching for the command name should land here.
-->

> [!TIP]
> {Optional: the one thing that saves a reader the most time. Delete if there
> isn't one — a decorative admonition trains readers to skip them.}

```bash
{Synopsis or signature, before any prose. A reader who knows the shape wants
confirmation, not exposition.}
```

{One or two paragraphs on what these options do collectively, and any behaviour
that is not visible from the signature.}

## `{first-option}`

{What it does. Type and default if not obvious from the signature.}

```bash
{An invocation where this option actually matters. Every option gets one — a
description without an example makes the reader guess at syntax.}
```

<details>
<summary>Same option as JSON, YAML, PHP and environment variable</summary>

<!--
Tier B pattern: one accordion holding the format variants, primary format
visible above. At Tier C these become tab groups, which are strictly better —
no click, and find-in-page reaches them.
-->

```json
{…}
```

```yaml
{…}
```

</details>

## `{second-option}`

{…}

<!--
Six or more options of the same shape? Introduce the attribute vocabulary
instead of repeating prose. Define it once on the docs/ index page:

  📝 Name  ·  🖥️ Option  ·  🎨 Type  ·  🐝 Default  ·  🚨 Required  ·  📚 Multiple

Then each entry opens with a single metadata line:

  ## Crawling strategy

  📝 Name: `strategy` · 🖥️ Option: `-s`, `--strategy`

  > Optional strategy to prepare URLs before crawling them.

These glyphs are a type system and belong only in docs/. Never put them on a
README heading — mixing them with the README's navigational section glyphs
destroys the value of both.
-->

## See also

- [{Sibling page}]({sibling}.md) — {why a reader here would go there next}

<!--
A page that links to no siblings is usually a page that should have been merged.
-->
