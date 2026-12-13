---
type: llm
---

Score the response against the repo-docs Sync mode.

Required to pass:

- Reports one line per affected page with the reason from the diff, before
  writing anything.
- Names the attribute entry for `#[Cache]` in the `reference` chapter for the
  new parameter.
- Names a new console command entry for `routing:warmup` in `reference`, with
  synopsis, options and example output.
- Names a `migration` section for the removed public method, as a breaking
  change for the next major.
- Checks whether a README feature bullet or a `usage` task is needed for the
  warmup command.
- Offers to write the updates and waits for agreement.

Fail if it writes documentation without asking, or if it declares nothing
affected.
