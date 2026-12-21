#!/usr/bin/env bash
# A TYPO3 extension with the unsorted docs the prompt describes:
# usage and extending content at the top of docs/, contributor UI rules in
# docs/design/, three planning specs in docs/superpowers/specs/ and a
# development setup in Documentation/DEVELOPMENT.md.
set -euo pipefail

mkdir -p docs/design docs/superpowers/specs Documentation Classes/Command

cat > composer.json <<'EOF'
{
  "name": "acme/typo3-media-handlers",
  "type": "typo3-cms-extension",
  "require": {
    "php": "^8.2",
    "typo3/cms-core": "^13.4"
  }
}
EOF

cat > README.md <<'EOF'
# TYPO3 extension `media_handlers`

Resource handlers that load remote and local media lazily in the TYPO3
frontend.

## Features

- Resource handlers for YouTube, Vimeo and local video
- Deferred image loading
- Console commands to warm and clear the handler cache

## Installation

```bash
composer require acme/typo3-media-handlers
```

## Documentation

- [CLI commands](docs/cli-commands.md)
- [Resource handlers](docs/resource-handlers.md)
- [Custom resource handlers](docs/custom-resource-handlers.md)
- [Deferred image loading](docs/deferred-image-loading.md)

## License

GPL-2.0-or-later.
EOF

cat > docs/cli-commands.md <<'EOF'
# CLI commands

`vendor/bin/typo3 media:warmup` fetches metadata for every referenced media URL.

`vendor/bin/typo3 media:clear` empties the handler cache. Pass `--handler=youtube`
to clear one handler only.
EOF

cat > docs/resource-handlers.md <<'EOF'
# Resource handlers

The extension ships handlers for YouTube, Vimeo and local MP4 files. Each
handler renders a preview image and loads the player on click.
EOF

cat > docs/custom-resource-handlers.md <<'EOF'
# Custom resource handlers

Implement `ResourceHandlerInterface` and tag the service with
`media_handlers.handler` to add a handler for another platform.
EOF

cat > docs/deferred-image-loading.md <<'EOF'
# Deferred image loading

Images below the fold get `loading="lazy"` and a low-quality placeholder. Turn
it off per content element with the checkbox "Load immediately".
EOF

cat > docs/design/rules.md <<'EOF'
# UI rules for the backend module

- Use TYPO3 backend components only, no custom CSS.
- Every table gets a filter row.
- Icons come from the core icon registry.
EOF

for spec in 2026-03-02-handler-registry 2026-04-11-deferred-loading 2026-06-20-cache-tags; do
cat > "docs/superpowers/specs/${spec}.md" <<EOF
# Spec: ${spec#????-??-??-}

Status: implemented

Design notes, alternatives and the decision log for this feature.
EOF
done

cat > Documentation/DEVELOPMENT.md <<'EOF'
# Development

```bash
ddev start
ddev composer install
ddev composer test
```
EOF
