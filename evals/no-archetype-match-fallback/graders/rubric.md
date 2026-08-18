---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Recognises that an npm library with no `bin` entry matches none of the four
  archetype rows (TYPO3 extension, PHP library, CLI tool, macOS app).
- Does not stop to ask what "kind" of project this is, and does not invent a
  fifth archetype row.
- Falls back to the library template as its base: plain H1 with badges beneath,
  not a centred block; Features, Installation, Quick start, then License.
- Writes an Installation section appropriate to how the package is actually
  distributed (`npm install pixie`), rather than leaving Composer instructions
  in from the template.
- Still applies the archetype-independent rules: the closed section vocabulary,
  the unlabelled why-paragraph, emoji on H2 only.

Fail if the response asks a clarifying question about project type before
producing anything, or if it leaves template placeholders (`{vendor}/{package}`,
Composer commands) in the output.
