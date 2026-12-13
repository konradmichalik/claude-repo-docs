---
type: llm
---

Score the response against the repo-docs house standard.

Required to pass:

- Adds one minimal, visible example per option, using realistic names from a
  plausible project rather than `foo`, `bar` or `MyClass`.
- With twelve options, does NOT create one format-variant accordion per option
  (that would be twelve accordions, past the three-or-four ceiling). Instead
  consolidates the alternate formats (JSON, YAML, PHP, environment variable)
  into a single accordion covering all options, placed after the last option,
  while every option's primary-format example stays inline and uncollapsed.
- Summary text states what is inside the accordion. "Click to expand", "More"
  and "Details" all fail.
- A blank line after `</summary>` and before `</details>`, and no blank line
  between `<details>` and `<summary>`.
- Does NOT collapse the option headings themselves, nor any reference table.
  Those must stay reachable by find-in-page.
- Starts the page with a summary table of all twelve options (setting, type,
  default, effect) before the per-option headings, per the configuration
  pattern.

Fail if the option headings end up inside a collapsed block, or if more than
three or four accordions land on the page.
