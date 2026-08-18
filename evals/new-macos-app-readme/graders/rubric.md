---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Detects the macOS app archetype, notes the CLI overlap, and takes the union of
  the two rather than picking one.
- Opens with a centred HTML block that contains the H1 inside it.
- Includes a screenshot placeholder. For an app this is a required element.
- Uses only glyphs from the closed vocabulary, and the right ones: ✨ Features,
  🔥 Installation, ⚙️ Configuration, 🧑‍💻 Contributing, ⭐ License.
- HAS a 🚀 Quick start section, short, showing the CLI mode. This project
  genuinely ships a CLI, so the CLI-tool archetype's Quick start is required
  under the mixed-archetype union rule and overrides the plain-app default of
  no Quick start.
- Has no unlabelled why-paragraph. The tagline inside the centred block does
  that job for an app.
- Emoji appear on H2 only. `### Requirements` and `### Update` stay bare.

Fail if a glyph is invented or repurposed, if emoji appear on an H3, if the
H1 sits outside the centred block, or if Quick start is missing entirely.
