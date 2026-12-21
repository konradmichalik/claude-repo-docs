# README structure

The README is the storefront: what this is, whether it is for me, how to
install it, the shortest path to success, where the rest is. About 100 lines at
most; `scripts/check-docs` warns above that.

## Skeleton

The order has no exceptions, so a reader finds the licence in the next
repository without reading.

```text
H1 (inside the centred block if there is one)
badges
why-paragraph            unlabelled; apps use the tagline instead
✨ Features
🔥 Installation
🚀 Quick start           every archetype except plain apps
… archetype middle …     tier S only, see below
🔗 Related               when sibling packages exist
📚 Documentation         tier M/L
🧑‍💻 Contributing
💎 Credits               when applicable
⭐ License
```

Features come before Installation: a reader decides whether to care before
deciding how to install.

## Header

Libraries, extensions and CLI tools: plain H1, general badges beneath.
Anything with a logo (apps, and extensions shipping
`Resources/Public/Icons/Extension.*`): centred block with the H1 inside it.

```markdown
<div align="center">

![Extension icon](Resources/Public/Icons/Extension.svg)

# TYPO3 extension `course_routing`

[![CI](…)](…) [![Coverage](…)](…)

</div>
```

Install badges (Packagist, TER, Homebrew) sit in the Installation subsection
they describe. Prefer badges derived from the manifest over hand-written version
strings, which nothing updates.

## Why-paragraph

Two to four sentences between header and Features: what did not exist, why the
obvious alternative fell short, what this does instead, with concrete names.
"There is no frontend equivalent to `AjaxRoutes.php`" places the reader; "a
modern, flexible routing solution" does not. Omit it for presets and config
bundles that have no interesting why.

## Archetype middle

At tier S the middle holds what would otherwise be chapters: `⚡ Usage`,
`⚙️ Configuration`, `🧩 Extending`, `📖 How it works`. At tier M/L these move to
their chapters and the README keeps only the Quick start and the 📚
Documentation table.

| Archetype | Installation | Notes |
| --- | --- | --- |
| TYPO3 extension | `### Requirements` (TYPO3, PHP), `### Composer`, `### TER` | TER badges from `typo3-badges.dev` in the TER subsection |
| PHP library | `### Requirements`, `### Composer` | |
| CLI tool | Prerequisites as a `> [!IMPORTANT]` admonition, one install method | A CLI README that lists every flag is the most common tier-M miss |
| macOS app | Homebrew, then `### Update` | No Quick start and no why-paragraph unless it also ships a real CLI; a current screenshot is required; `⚙️ Configuration` for tokens, permissions, first launch |

## Sections

- **✨ Features:** bullets with a bold lead-in, one line each. At tier M/L the
  lead-in links into the chapter: `- [**Typed arguments**](docs/usage.md#typed-arguments): …`
- **🔥 Installation:** `### Requirements` first, then one bare H3 per method.
- **🚀 Quick start:** one code block, one result sentence, never collapsed.
- **📚 Documentation:** the chapter table from `docs/README.md`, two columns,
  the second saying what the reader finds.
- **Admonitions:** GitHub syntax (`> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`,
  `> [!WARNING]`), at most three per README.

## Not in a README

Licence text (`LICENSE`), contribution process (`CONTRIBUTING.md`), version
history (`CHANGELOG.md`, generated from commits or releases), agent instructions
(`AGENTS.md`), roadmaps, design reasoning (concepts).
