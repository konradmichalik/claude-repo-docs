<!--
Template: TYPO3 extension (tier S/M)
Replace {owner}, {repo}, {vendor}/{package}, {extension_key}.
Prefer manifest-derived badges over hand-written version strings — a static
"TYPO3 13.4 | 14.3" badge is drift waiting to happen.
-->

<div align="center">

![Extension icon](Resources/Public/Icons/Extension.png)

# TYPO3 extension `{extension_key}`

[![Latest Stable Version](https://typo3-badges.dev/badge/{extension_key}/version/shields.svg)](https://extensions.typo3.org/extension/{extension_key})
[![Supported PHP Versions](https://img.shields.io/packagist/dependency-v/{vendor}/{package}/php?logo=php)](https://packagist.org/packages/{vendor}/{package})
[![CGL](https://img.shields.io/github/actions/workflow/status/{owner}/{repo}/cgl.yml?label=cgl&logo=github)](https://github.com/{owner}/{repo}/actions/workflows/cgl.yml)
[![Tests](https://img.shields.io/github/actions/workflow/status/{owner}/{repo}/tests.yml?label=tests&logo=github)](https://github.com/{owner}/{repo}/actions/workflows/tests.yml)
[![Coverage](https://img.shields.io/coverallsCoverage/github/{owner}/{repo}?logo=coveralls)](https://coveralls.io/github/{owner}/{repo})
[![License](https://poser.pugx.org/{vendor}/{package}/license)](LICENSE)

</div>

{What the extension does, in one or two sentences.}

{What gap it closes. Name the TYPO3 API it complements or replaces, and link to
the core documentation for it. This is the paragraph that tells a reader whether
they have the right extension.}

## ✨ Features

- **{Capability}**: {one line}
- **{Capability}**: {one line}

## 🔥 Installation

### Requirements

- TYPO3 >= {version}
- PHP {version}+

### Composer

[![Packagist](https://img.shields.io/packagist/v/{vendor}/{package}?label=version&logo=packagist)](https://packagist.org/packages/{vendor}/{package})
[![Packagist Downloads](https://img.shields.io/packagist/dt/{vendor}/{package}?color=brightgreen)](https://packagist.org/packages/{vendor}/{package})

```bash
composer require {vendor}/{package}
```

### TER

[![TER version](https://typo3-badges.dev/badge/{extension_key}/version/shields.svg)](https://extensions.typo3.org/extension/{extension_key})
[![TER downloads](https://typo3-badges.dev/badge/{extension_key}/downloads/shields.svg)](https://extensions.typo3.org/extension/{extension_key})

Download the zip file from the [TYPO3 extension repository (TER)](https://extensions.typo3.org/extension/{extension_key}).

## 🚀 Quick start

```php
{Shortest working example. Real class and table names from a plausible project.
Never collapsed.}
```

{One sentence naming the result.}

<details>
<summary>{Concretely what is inside — e.g. "Same route with caching and rate limiting"}</summary>

```php
{The complete version.}
```

</details>

## 📖 How it works

<!-- Only where the mechanism is non-obvious. Otherwise delete. -->

## 🔗 Related

<!-- Keep this section above 📚 Documentation (references/readme.md). Sibling extensions. Delete if none. -->

## 📚 Documentation

<!--
Tier M/L only.
If the extension ships Documentation/ for docs.typo3.org, link there instead
and do not maintain docs/ in parallel — two trees will diverge.
-->

| Chapter | What's inside |
|-------|---------------|
| [{Chapter}](docs/{chapter}.md) | {What the reader will find} |

## 🧑‍💻 Contributing

Please have a look at [`CONTRIBUTING.md`](CONTRIBUTING.md).

## ⭐ License

<!--
GPL-2.0-or-later is not a placeholder here. TYPO3 core is GPL-2.0-or-later and
extensions published to the TER are expected to be compatible with it, so this
is the archetype default rather than a copied-in choice.
-->

This project is licensed under [GNU General Public License 2.0 (or later)](LICENSE).
