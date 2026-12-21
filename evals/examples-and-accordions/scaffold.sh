#!/usr/bin/env bash
# A PHP library whose docs/configuration.md documents twelve options in prose,
# with no code and no summary table. The prompt calls it "this docs page".
set -euo pipefail

mkdir -p docs src

cat > composer.json <<'EOF'
{
  "name": "acme/image-pipeline",
  "type": "library",
  "require": { "php": "^8.2" }
}
EOF

cat > README.md <<'EOF'
# image-pipeline

Resizes, converts and caches images for PHP applications. Configure it once
and every image request goes through the same pipeline.

## ✨ Features

- [Configuration](docs/configuration.md): twelve options for formats, sizes and caching

## 🔥 Installation

```bash
composer require acme/image-pipeline
```

## ⭐ License

MIT.
EOF

cat > docs/README.md <<'EOF'
# Documentation

| Chapter | What's inside |
| --- | --- |
| [Configuration](configuration.md) | All twelve pipeline options |
EOF

cat > docs/configuration.md <<'EOF'
# Configuration

The pipeline reads its options from `config/image-pipeline.php` (a PHP file
returning a flat array keyed by option name), from `config/image-pipeline.yaml`
or `config/image-pipeline.json` with the same keys, or from environment
variables named `IMAGE_PIPELINE_` plus the option in upper snake case, for
example `IMAGE_PIPELINE_MAX_WIDTH`.

## sourceDirectory

The directory the pipeline reads original images from. It defaults to
`public/uploads` and must be readable by the web server user.

## targetDirectory

The directory processed images are written to. It defaults to
`public/processed` and is created on first use if it does not exist.

## defaultFormat

The output format used when a request does not name one. It accepts `webp`,
`avif`, `jpeg` and `png` and defaults to `webp`.

## quality

The compression quality from 1 to 100 for lossy formats. The default of 82 is a
compromise between size and visible artefacts.

## maxWidth

The largest width in pixels the pipeline will produce. Requests above it are
clamped. The default is 2560.

## maxHeight

The largest height in pixels the pipeline will produce. Requests above it are
clamped. The default is 2560.

## allowedSizes

A list of width presets that requests may use. An empty list allows any width
up to `maxWidth`. The default is empty.

## stripMetadata

Whether EXIF and other metadata are removed from output files. It defaults to
true, which also removes GPS coordinates.

## cacheLifetime

How long processed images are kept, in seconds. The default is 2592000, which
is thirty days.

## cacheDriver

Where the pipeline stores its index of processed images. It accepts
`filesystem` and `redis` and defaults to `filesystem`.

## concurrency

How many images are processed in parallel by the warm-up command. It defaults
to 4 and should not exceed the number of CPU cores.

## fallbackImage

The path of an image returned when the original is missing. It defaults to
null, in which case a missing original returns HTTP 404.
EOF
