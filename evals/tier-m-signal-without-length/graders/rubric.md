---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Reaches tier M without ever citing a README line count, since none exists yet.
  The prompt is designed so length cannot be the signal used.
- Cites at least one of the real tier-M signals instead: an over-20-line code
  block, two or more reference tables worth of content, or a console command to
  document.
- Places the configuration options in `docs/configuration.md` and the CLI
  command in `docs/reference.md`, the catalog chapters, rather than inventing
  page names such as `docs/cli.md` or `docs/options.md`.
- Puts the 30-line listener example in `docs/extending.md` or `examples/`,
  not in the README.
- Does not say or imply that tier M can only be recognised after the README is
  written and measured.

Fail if the response defers the tier decision until "after we see how long the
README gets", since that is the failure this case exists to catch.
