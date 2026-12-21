<!-- markdownlint-disable MD051 -- placeholder anchors; remove with the other template comments -->
<!--
Template: console commands, as a section of docs/reference.md (tier M, items as
H3 under "## Console commands") or as docs/reference/commands.md (tier L, items
as H2, breadcrumb on line 1).
Every command: synopsis, options table, example, output. Long output, JSON and
verbose variants go into an accordion; command and option names never do.
-->

# Console commands

{One sentence: what the commands are for and how they are called, e.g.
`vendor/bin/typo3 <command>`.}

| Command | Purpose |
| --- | --- |
| [`{vendor:command}`](#{anchor}) | {One line} |

## `{vendor:command}`

{One sentence.}

```bash
vendor/bin/typo3 {vendor:command} [--{option}=VALUE]
```

| Option | Effect |
| --- | --- |
| `--{option}` | {Effect, with default} |

```bash
vendor/bin/typo3 {vendor:command} --{option}={realistic value}
```

<details>
<summary>Example output{, as table and as JSON}</summary>

```text
{Real output, not an abbreviated sketch}
```

</details>
