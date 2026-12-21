#!/usr/bin/env bash
# A tier-M TYPO3 extension in git. main holds the documented state; the
# checked-out branch feature/warmup makes exactly the three changes the prompt
# names: a new #[Cache] parameter, a new routing:warmup command and the removal
# of RouteMatcher::matchLegacy().
set -euo pipefail

git_commit() {
    git -c user.name="Eval" -c user.email="eval@example.com" commit -q -m "$1"
}

mkdir -p Classes/Attribute Classes/Command Classes/Routing docs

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

cat > Classes/Attribute/Cache.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Attribute;

#[\Attribute(\Attribute::TARGET_METHOD)]
final class Cache
{
    public function __construct(
        public readonly int $lifetime = 3600,
        public readonly array $tags = [],
    ) {}
}
EOF

cat > Classes/Routing/RouteMatcher.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Routing;

final class RouteMatcher
{
    public function match(string $path): ?array { return null; }

    public function matchLegacy(string $path): ?array { return $this->match($path); }
}
EOF

cat > Classes/Command/ListCommand.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Command;

use Symfony\Component\Console\Attribute\AsCommand;
use Symfony\Component\Console\Command\Command;

#[AsCommand(name: 'routing:list', description: 'List all registered routes')]
final class ListCommand extends Command {}
EOF

cat > README.md <<'EOF'
# TYPO3 extension `course_routing`

Attribute-based routing for TYPO3 frontend endpoints.

## ✨ Features

- [Attribute routes](docs/usage.md#declare-a-route): one attribute per endpoint
- [Response caching](docs/reference.md#cache): opt-in, tag-based invalidation
- [Route listing](docs/reference.md#routinglist): see every registered route

## 🔥 Installation

```bash
composer require acme/typo3-course-routing
```

## 📚 Documentation

| Chapter | What's inside |
| --- | --- |
| [Usage](docs/usage.md) | Declaring a route, URL generation |
| [Reference](docs/reference.md) | The `#[Route]` and `#[Cache]` attributes, console commands |
| [Migration](docs/migration.md) | Upgrading from 1.x |

## ⭐ License

GPL-2.0-or-later.
EOF

cat > docs/README.md <<'EOF'
# Documentation

| Chapter | What's inside |
| --- | --- |
| [Usage](usage.md) | Declaring a route, URL generation |
| [Reference](reference.md) | The `#[Route]` and `#[Cache]` attributes, console commands |
| [Migration](migration.md) | Upgrading from 1.x |
EOF

cat > docs/usage.md <<'EOF'
# Usage

How to declare routes and generate URLs for them.

## Declare a route

1. Add `#[Route('/api/courses/{id}')]` to a public controller method.
1. Flush the caches.
EOF

cat > docs/reference.md <<'EOF'
# Reference

Attributes and console commands of the extension.

## Attributes

### Route

| Parameter | Type | Default | Effect |
| --- | --- | --- | --- |
| `path` | string | required | URL path with `{placeholders}` |

### Cache

| Parameter | Type | Default | Effect |
| --- | --- | --- | --- |
| `lifetime` | int | `3600` | Seconds the response is cached |
| `tags` | array | `[]` | Cache tags for invalidation |

## Console commands

### routing:list

List all registered routes.

```bash
vendor/bin/typo3 routing:list
```
EOF

cat > docs/migration.md <<'EOF'
# Migration

## 1.x to 2.0

`RouteCollector::collect()` was renamed to `RouteCollector::build()`.
EOF

git init -q -b main
git add -A
git_commit "feat: initial release"

git switch -q -c feature/warmup

cat > Classes/Attribute/Cache.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Attribute;

#[\Attribute(\Attribute::TARGET_METHOD)]
final class Cache
{
    public function __construct(
        public readonly int $lifetime = 3600,
        public readonly array $tags = [],
        public readonly int $staleWhileRevalidate = 0,
    ) {}
}
EOF

cat > Classes/Command/WarmupCommand.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Command;

use Symfony\Component\Console\Attribute\AsCommand;
use Symfony\Component\Console\Command\Command;
use Symfony\Component\Console\Input\InputOption;

#[AsCommand(name: 'routing:warmup', description: 'Pre-render cached routes')]
final class WarmupCommand extends Command
{
    protected function configure(): void
    {
        $this->addOption('site', null, InputOption::VALUE_REQUIRED, 'Limit to one site identifier');
    }
}
EOF

cat > Classes/Routing/RouteMatcher.php <<'EOF'
<?php

declare(strict_types=1);

namespace Acme\CourseRouting\Routing;

final class RouteMatcher
{
    public function match(string $path): ?array { return null; }
}
EOF

git add -A
git_commit "feat: add route warmup and stale-while-revalidate"
