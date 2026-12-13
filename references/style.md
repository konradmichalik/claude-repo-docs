# Writing style

## Language

English for everything committed to a repository, whatever language the work
was discussed in. Concepts in `docs/.concepts/` are the exception: any language.

## Scannable first

Readers scan headings, the first words of paragraphs, code and tables. Write
for that:

- The first sentence of a page or section carries its point.
- Paragraphs of at most three sentences, sentences under ~25 words.
- Parallel things go into a table or list, never into a sequence of sentences.
- Example first, explanation second.

## Voice

Imperative for instructions ("Add a `version-bumper.yaml`"), present tense for
behaviour ("Routes are collected at container compile time"). Second person is
fine; avoid "we" in a single-maintainer repository.

Keep modality: "must", "should" and "may" are three different promises.

## Cut on sight

- **Marketing words:** seamless, robust, powerful, blazing fast, elegant,
  modern. If it is fast, give the number.
- **Filler:** "it's worth noting", "as mentioned above", "simply", "just".
  "Simply" tells a stuck reader that their difficulty is unreasonable.
- **The obvious:** "here you can configure the extension"; a Description
  column that repeats the option name.
- **Emoji** anywhere except README H2s.

Never cut constraints, warnings, error conditions or version requirements.
Concision removes words, not facts.

## Honest limitations

State what does not work and why. A documented limitation is information; an
undocumented one is a bug report you will have to answer. Measured costs beat
adjectives: "about 0.6 ms more than a hand-written middleware" persuades because
it can be checked.

## Tables

Consistent columns within a repository. Options:
`Option | Type | Default | Effect`. One attribute per item is a list, not a
table.

## Mechanics

`markdownlint-cli2` with `assets/.markdownlint-cli2.jsonc` enforces one H1,
heading increments, blank lines around blocks, `-` bullets, `1.` ordered lists,
fenced code with a language, and no trailing whitespace. Line length is not
enforced; wrap around 80 where it helps the diff.
