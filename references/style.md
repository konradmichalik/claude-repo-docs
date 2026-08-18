# Writing style

## Language

**English for everything committed to a repository** — README, `docs/`, code
comments, commit messages, issue templates, CHANGELOG. This holds regardless of
the language the work was discussed in. Discussion is for the author; the
repository is for everyone else.

The exception is a deliberate localised document (a German migration guide for a
German-speaking team), which is named for it: `docs/migration.de.md`.

## Voice

Imperative for instructions: "Add a `version-bumper.yaml` config file", not
"You can add" or "One should add". Present tense for behaviour: "Routes are
collected at container compile time".

Second person is fine and often clearer than passive constructions. Avoid "we" —
in a single-maintainer repository it is a fiction, and readers notice.

## Concision

Write the shortest version that carries the fact. Cut ornament, keep
information.

Never cut: constraints, warnings, error conditions, version requirements,
anything a reader would be harmed by not knowing. Concision is about removing
words, not removing content.

Preserve modality when editing. "must", "should" and "may" are three different
obligations, and flattening them changes what the documentation promises.

## Anti-patterns

Remove these on sight.

**Marketing vocabulary** — seamlessly, robust, powerful, blazing fast,
enterprise-grade, elegant, modern, cutting-edge. They carry no information and
cost credibility. If something is fast, give the number.

**Groundless future claims** — "designed for future extensibility", "easy to
scale", "ready for whatever comes next". Either it is true and demonstrable, or
it is a wish.

**Hollow transitions** — "it's worth noting that", "in conclusion", "as
mentioned above", "simply", "just". `simply` and `just` are worse than filler:
they tell a reader who is stuck that their difficulty is unreasonable.

**Restating the obvious** — a Configuration section that says "here you can
configure the extension", a parameter table whose Description column repeats the
parameter name.

**Emoji outside the vocabulary** — no emoji in prose, in bullets, in tables, on
H3s. The section glyphs are a fixed set doing a navigational job; scattering
more around dilutes them into decoration.

There is exactly one sanctioned exception: the attribute vocabulary on `docs/`
reference pages (`📝 Name`, `🖥️ Option`, `🎨 Type`, …), which is a type system
rather than decoration and is defined in `docs-folder.md`. It runs inline and in
tables by design, and it never appears in a README.

## Honesty about limitations

State what does not work. A documented limitation is information; an undocumented
one is a bug report, a confused user, and an issue you have to answer.

Good, from a real README:

> GitHub only for now. GitLab has no confirmed re-request endpoint (remove and
> re-add of `reviewer_ids` is unverified, and `reset_approvals` is the wrong
> tool), so it exits with a clear message pending #4.

That paragraph tells a GitLab user to stop trying, tells them why, and shows the
question is being tracked. Its absence would have produced a bug report.

The same applies to measured costs. Publishing "dispatching a matched route
costs ~0.6 ms more than a hand-written middleware" is more persuasive than any
adjective, because it is checkable.

## Tables

Use them for anything with parallel structure — options, flags, comparisons,
output shapes. Prose describing five options in sequence is a table that has not
been drawn yet.

Keep column sets consistent within a document. For options:
`Option | Type | Required | Description`. Do not reorder between pages.

Do not use tables for things with one attribute — that is a list.

## Code blocks

See `code-examples.md` for where examples are mandatory, how to size them, and
when to collapse them behind an accordion. Two mechanics that belong here:

Always tag the language. Untagged blocks lose highlighting and tell tooling
nothing.

Shell blocks: no `$` prompt prefix unless output is interleaved, since the prefix
breaks copy-paste. Show output only when it is the point.

## Formatting mechanics

Enforced by `markdownlint-cli2` — the config ships in `assets/`. The rules worth
knowing because they change how you write:

- One H1 per document, headings increment by one level
- Blank line before and after headings, lists and code blocks
- `-` for unordered lists, `1.` repeated for ordered lists
- Bare URLs wrapped in `<>` or given link text
- File ends with a single newline
- No trailing whitespace, except two spaces used deliberately as a line break

Line length is not enforced. Wrapping around 80 characters keeps diffs readable
and is worth doing by hand, but a hard limit fights tables and long URLs for no
gain.
