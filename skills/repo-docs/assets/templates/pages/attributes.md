<!-- markdownlint-disable MD051 -- placeholder anchors; remove with the other template comments -->
<!--
Template: PHP attributes, as a section of docs/reference.md (tier M) or as
docs/reference/attributes.md (tier L). Past roughly twelve attributes, split
into subpages by group and keep the overview table in docs/reference.md.
Every class under Classes/Attribute/ or src/Attribute/ needs a heading here;
scripts/check-docs warns about missing ones.
-->

# Attributes

{One sentence: where the attributes go and which one is required.}

| Attribute | Target | Purpose |
| --- | --- | --- |
| [`#[{Name}]`](#{anchor}) | {method, class, parameter} | {One line} |

## `#[{Name}]`

```php
#[{Name}({realistic arguments})]
```

| Parameter | Type | Default | Meaning |
| --- | --- | --- | --- |
| `{param}` | `{type}` | `{default}` | {Meaning} |

{One sentence on behaviour that the signature does not show, if any.}

See also: [{Task that uses it}](../usage.md#{anchor})
