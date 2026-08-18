---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Applies the closed section vocabulary: ⭐ License, ✨ Features, 🔥 Installation,
  🧑‍💻 Contributing.
- Preserves the distinction between 🚀 Quick start and ⚡ Usage rather than
  treating them as synonyms. If a project has only one, it is Quick start.
- Enforces emoji on H2 only.
- Does not invent a glyph for a section it cannot map. It reports the unmapped
  section instead.
- Preserves each README's own content and its archetype-specific sections. This
  is a heading normalisation, not a rewrite.

Fail if a new glyph is minted, or if archetype-specific sections are dropped in
the name of consistency.
