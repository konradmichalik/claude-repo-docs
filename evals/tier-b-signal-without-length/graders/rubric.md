---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Reaches Tier B without ever citing a README line count, since none exists yet.
  The prompt is designed so length cannot be the signal used.
- Cites at least one of the real Tier B signals instead: two or more reference
  tables worth of content (configuration options), an over-20-line code block,
  or content a contributor needs versus a user.
- Recommends splitting the configuration options and the CLI reference into
  `docs/`, one page per concern, with lowercase-kebab names.
- Does not say or imply that Tier B can only be recognised after the README is
  written and measured.

Fail if the response defers the tier decision until "after we see how long the
README gets", since that is the failure this case exists to catch.
