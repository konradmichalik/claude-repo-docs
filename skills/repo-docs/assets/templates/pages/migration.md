<!--
Template: docs/migration.md (tier M, one H2 per upgrade, H3 per breaking
change) or docs/migration/v{n}-to-v{n+1}.md (tier L).
Automatic migration (Rector rule, command) comes first. Then before and after,
one sentence of why. Never collapse a breaking change.
-->

# Migration

## From {n}.x to {n+1}.x

### {What changed, named by the reader's code, e.g. "`eID` script becomes a route"}

{One sentence why, and whether a tool does it automatically.}

Before:

```php
{Old code}
```

After:

```php
{New code}
```
