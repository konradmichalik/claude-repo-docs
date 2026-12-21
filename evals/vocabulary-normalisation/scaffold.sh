#!/usr/bin/env bash
# Three READMEs with drifted headings:
# - a TYPO3 extension with 📜 License, an emoji H3 and an archetype section
# - a CLI tool with "Getting started" and a separate Usage section
# - a PHP library with no glyphs and one section the vocabulary cannot map
#   ("Sponsors"), which must be reported, not given a new glyph
set -euo pipefail

mkdir -p typo3-course-routing revkit image-pipeline

cat > typo3-course-routing/README.md <<'EOF'
# TYPO3 extension `course_routing`

Attribute-based routing for TYPO3 frontend endpoints.

## 🌟 Features

- Attribute routes
- Response caching

## 📦 Installation

### 🧱 Requirements

- TYPO3 13.4 or 14

```bash
composer require acme/typo3-course-routing
```

## 🧩 Extending

Implement `RouteProviderInterface` to add routes from another source.

## Contributing

Pull requests welcome.

## 📜 License

GPL-2.0-or-later.
EOF

cat > revkit/README.md <<'EOF'
# revkit

Reads pull request reviews from GitHub and GitLab for agents and scripts.

## Features

- Unresolved comments in one format

## Install

```bash
composer global require acme/revkit
```

## 🏁 Getting started

```bash
revkit comments --unresolved
```

## ⚡ Usage

Four commands: `comments`, `checks`, `rerequest`, `status`.

## 🤝 Contributing

Run `composer test` first.

## ⚖️ License

MIT.
EOF

cat > image-pipeline/README.md <<'EOF'
# image-pipeline

Resizes, converts and caches images for PHP applications.

## What it does

- Resizing and format conversion
- Filesystem or Redis cache

## Installation

```bash
composer require acme/image-pipeline
```

## Usage

```php
$url = $pipeline->url('uploads/hero.jpg', width: 1200);
```

## Sponsors

Development is funded by Acme GmbH.

## License

MIT.
EOF
