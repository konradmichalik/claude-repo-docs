#!/usr/bin/env bash
# Builds a small TYPO3-extension fixture with known, planted drift:
# - README badge and Requirements say TYPO3 12.4|13.4; composer.json requires ^13.4||^14.0
# - README documents `routing:warmup`, which does not exist; the actual second
#   command is `routing:openapi`, which the README never mentions
# - README documents docs/CACHING.md; the real file is docs/caching.md
# - docs/rate-limiting.md exists but is not linked from the README at all
set -euo pipefail

mkdir -p docs Classes/Command .github/workflows

cat > composer.json <<'EOF'
{
  "name": "acme/typo3-course-routing",
  "type": "typo3-cms-extension",
  "require": {
    "php": "^8.2",
    "typo3/cms-core": "^13.4 || ^14.0"
  }
}
EOF

cat > README.md <<'EOF'
# TYPO3 extension `course_routing`

[![TYPO3](https://img.shields.io/badge/TYPO3-12.4%20%7C%2013.4-orange.svg)](https://get.typo3.org/)
[![Tests](https://img.shields.io/github/actions/workflow/status/acme/course-routing/ci.yml?label=tests)](https://github.com/acme/course-routing/actions/workflows/ci.yml)

Attribute-based routing for TYPO3 frontend endpoints.

## Features

- Typed arguments: methods receive type-cast values
- Response caching: opt-in, tag-based invalidation

## Installation

### Requirements

- TYPO3 >= 12.4
- PHP 8.1+

### Composer

```bash
composer require acme/course-routing-ext
```

## Quick start

```php
#[Route(path: '/api/courses/{id}', name: 'course_show')]
public function show(int $id): ResponseInterface
{
    return new JsonResponse(['id' => $id]);
}
```

## Usage

```bash
vendor/bin/typo3 routing:list
vendor/bin/typo3 routing:warmup
```

## Documentation

| Topic | What's inside |
|-------|---------------|
| [Usage](docs/usage.md) | Usage |
| [Caching](docs/CACHING.md) | Caching |

## License

GPL-2.0-or-later
EOF

cat > docs/usage.md <<'EOF'
# Usage

The `#[Route]` attribute registers a frontend endpoint.
EOF

cat > docs/caching.md <<'EOF'
# Caching

Opt-in response caching with tag-based invalidation.
EOF

cat > docs/rate-limiting.md <<'EOF'
# Rate limiting

The `#[RateLimit]` attribute throttles an endpoint per client.
EOF

cat > Classes/Command/OpenApiCommand.php <<'EOF'
<?php
// Command name: routing:openapi
EOF

cat > .github/workflows/tests.yml <<'EOF'
name: tests
on: [push]
EOF
