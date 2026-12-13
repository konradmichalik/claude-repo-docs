<!--
Template: CLI tool (tier S/M)
The most common tier-M miss is a CLI README that documents every flag.
Command reference, output schemas and exit codes belong in docs/ once they
exceed one table.
-->

# {tool-name}

{What it does and why it exists, in one or two sentences. If it exists to solve
a problem another tool solves badly, say which and how.}

## ✨ Features

- **{Capability}**: {one line}
- **{Capability}**: {one line}

## 🔥 Installation

```bash
{install command}
```

> [!IMPORTANT]
> {Prerequisites that would otherwise cause a confusing failure — required
> binaries, runtime versions, authentication.}

## 🚀 Quick start

```bash
{One command. The one that works with no configuration.}
```

{One sentence naming what happened.}

## ⚡ Usage

{One paragraph on the general shape: how the tool discovers context, what it
writes to stdout versus stderr, what the exit codes mean.}

```bash
{command} {subcommand} [options]     # {what it does}
{command} {subcommand} [options]     # {what it does}
```

<details>
<summary>Example output</summary>

<!--
Output samples over ~15 lines belong here rather than inline. Keep the command
that produced them visible above.
-->

```json
{Realistic output, not an abbreviated sketch.}
```

</details>

<!--
Tier M/L: keep the command list here as an overview and move the per-command
reference (every flag, output shape, exit code) to docs/reference.md, one H2
per command. Then replace the detail below with the 📚 Documentation table.
-->

## 📚 Documentation

<!-- Tier M/L only. Delete at tier S. -->

| Chapter | What's inside |
|-------|---------------|
| [{Chapter}](docs/{chapter}.md) | {What the reader will find} |

## 🧑‍💻 Contributing

Please have a look at [`CONTRIBUTING.md`](CONTRIBUTING.md).

## ⭐ License

<!-- Replace {license}. Do not inherit this template's licence by accident. -->

This project is licensed under [{license}](LICENSE).
