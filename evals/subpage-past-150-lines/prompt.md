---
name: Subpage that outgrows 150 lines
tags: [tier, catalog, layout]
runs: 3
allowed_tools: [Read, Glob, Grep]
---

In our TYPO3 extension `docs/reference/attributes.md` has grown to 450 lines. It
documents about 20 attributes in four groups: connection and endpoints,
parameters, mapping, and behaviour. `docs/reference.md` already lists it. How
should I split it, and where do the new files go?
