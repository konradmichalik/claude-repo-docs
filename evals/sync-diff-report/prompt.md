---
name: Sync mode maps a diff to affected pages
tags: [sync, freshness]
runs: 3
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit]
---

I'm about to open a PR. The branch adds a parameter `staleWhileRevalidate` to
`Classes/Attribute/Cache.php`, adds a new console command `routing:warmup` in
`Classes/Command/WarmupCommand.php`, and removes the public method
`RouteMatcher::matchLegacy()`. Which docs do I need to touch?
