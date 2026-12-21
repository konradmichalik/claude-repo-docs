#!/usr/bin/env bash
# A tier-M TYPO3 extension whose backend module concept is built:
# - user-facing parts (module location, filters, flush action) belong in docs/usage.md
# - a contributor rule (backend UI components only) belongs in CONTRIBUTING.md
# - rationale and the rejected alternative stay in the concept
set -euo pipefail

mkdir -p docs/.concepts Classes/Controller Resources/Private/Templates/Backend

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

Attribute-based routing for TYPO3 frontend endpoints. Declare a route on a
controller method and the extension registers it, caches it and generates URLs
for it.

## ✨ Features

- [Attribute routes](docs/usage.md#declare-a-route): one attribute per endpoint
- [Typed arguments](docs/usage.md#typed-arguments): methods receive cast values

## 🔥 Installation

```bash
composer require acme/typo3-course-routing
```

## 📚 Documentation

| Chapter | What's inside |
| --- | --- |
| [Usage](docs/usage.md) | Declaring a route, typed arguments, URL generation |

## 🧑‍💻 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## ⭐ License

GPL-2.0-or-later.
EOF

cat > docs/README.md <<'EOF'
# Documentation

| Chapter | What's inside |
| --- | --- |
| [Usage](usage.md) | Declaring a route, typed arguments, URL generation |
EOF

cat > docs/usage.md <<'EOF'
# Usage

How to declare routes and generate URLs for them.

## Declare a route

1. Add `#[Route('/api/courses/{id}')]` to a public controller method.
1. Flush the caches.

## Typed arguments

Route arguments are cast to the method's parameter types.
EOF

cat > CONTRIBUTING.md <<'EOF'
# Contributing

## Development setup

```bash
ddev start && ddev composer install
```

## Running tests

```bash
ddev composer test
```
EOF

cat > Classes/Controller/RouteModuleController.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Controller;

final class RouteModuleController
{
    public function listAction(): void {}
    public function flushAction(): void {}
}
EOF

cat > docs/.concepts/2026-09-13-backend-module.md <<'EOF'
# Backend module for registered routes

Status: draft

## Idea

Editors and integrators cannot see which routes exist. A backend module under
Site Management > Routes lists every registered route with path, HTTP method,
controller and cache state. A filter narrows the list by path prefix and by
HTTP method. A button "Flush route cache" rebuilds the route table without
flushing all caches.

## Decisions

- Only administrators see the module, because routes expose controller classes.
- The module uses TYPO3 backend components only (`<be:infobox>`, the core
  table styles), no custom CSS. Every later change to the module must follow
  this so it keeps working with backend theme updates.

## Alternatives considered

- A CLI-only listing (`routing:list`). Rejected: integrators asked for a UI.
- A dashboard widget. Rejected: too little room for the table.

## Open questions

- Pagination above 500 routes? Not needed for any known installation.
EOF
