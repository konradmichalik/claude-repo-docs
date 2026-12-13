<!--
Template: PHP library (tier S/M)
Replace {owner}, {repo}, {vendor}/{package}, {Package Name}.
Delete sections that do not apply — do not leave empty headings.
-->

# {Package Name}

[![CGL](https://img.shields.io/github/actions/workflow/status/{owner}/{repo}/cgl.yml?label=cgl&logo=github)](https://github.com/{owner}/{repo}/actions/workflows/cgl.yml)
[![Tests](https://img.shields.io/github/actions/workflow/status/{owner}/{repo}/tests.yml?label=tests&logo=github)](https://github.com/{owner}/{repo}/actions/workflows/tests.yml)
[![Coverage](https://img.shields.io/coverallsCoverage/github/{owner}/{repo}?logo=coveralls)](https://coveralls.io/github/{owner}/{repo})
[![Supported PHP Versions](https://img.shields.io/packagist/dependency-v/{vendor}/{package}/php?logo=php)](https://packagist.org/packages/{vendor}/{package})
[![License](https://poser.pugx.org/{vendor}/{package}/license)](LICENSE)

{Two to four sentences: what did not exist before, why the obvious alternative
was inadequate, what this does instead. Name things concretely. No section
heading — this paragraph must not be skippable.}

## ✨ Features

- **{Capability}**: {one line, what it does for the reader}
- **{Capability}**: {…}

<!-- Tier M/L: link each bold lead-in into its chapter, e.g.
- [**{Capability}**](docs/{chapter}.md): {one line}
-->

## 🔥 Installation

### Requirements

- PHP {version}+

### Composer

[![Packagist](https://img.shields.io/packagist/v/{vendor}/{package}?label=version&logo=packagist)](https://packagist.org/packages/{vendor}/{package})
[![Packagist Downloads](https://img.shields.io/packagist/dt/{vendor}/{package}?color=brightgreen)](https://packagist.org/packages/{vendor}/{package})

```bash
composer require {vendor}/{package}
```

## 🚀 Quick start

{One sentence of setup.}

```php
{The shortest example that produces a visible result. Real names, not
placeholders. Never collapsed — this block must work without a click.}
```

{One sentence naming the result.}

<details>
<summary>{Concretely what is inside — e.g. "Full example with caching and typed arguments"}</summary>

<!--
Blank line after </summary> and before </details> are required, or GitHub
renders the fenced block as literal text.
-->

```php
{The complete version, for readers who want everything at once.}
```

</details>

## ⚡ Usage

<!--
Tier S only. At tier M/L this section moves to docs/usage.md and the
📚 Documentation table below replaces it.
-->

## 📚 Documentation

<!-- Tier M/L only. Delete at tier S. -->

| Chapter | What's inside |
|-------|---------------|
| [{Chapter}](docs/{chapter}.md) | {What the reader will find — not a restated title} |

## 🧑‍💻 Contributing

Please have a look at [`CONTRIBUTING.md`](CONTRIBUTING.md).

## ⭐ License

<!-- Replace {license}. Do not inherit this template's licence by accident. -->

This project is licensed under [{license}](LICENSE).
