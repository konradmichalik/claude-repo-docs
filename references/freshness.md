# Freshness verification

Documentation that restates something the code decides will eventually disagree
with it. Every check below compares a claim in the documentation against its
source of truth in the repository. Run them all before declaring documentation
done, and run them in review mode regardless of what else was asked.

Order matters: these are sorted by what a wrong answer costs the reader.

## 1. Version and platform claims

**Source of truth:** `composer.json` (`require`), `package.json` (`engines`),
`Package.swift` (`platforms`), `Cargo.toml` (`rust-version`).

Check the README Requirements section, any badge that encodes a version, and the
support matrix if there is one. This is the highest-cost failure: someone
installs, it breaks, and they conclude the project is broken rather than that
the README was old.

Watch for the badge specifically — a hand-written
`![TYPO3](…TYPO3-13.4%20%7C%2014.3-orange.svg)` badge is a static string that no
tooling updates. Prefer badges derived from the manifest
(`img.shields.io/packagist/dependency-v/…`) so this class of drift cannot occur.

## 2. Commands and their flags

**Source of truth:** the command definitions — `configure()` in Symfony Console
commands, the argument parser, or `--help` output captured by running it.

For every documented command: does it still exist, are the flags spelled the
same, are documented defaults still the defaults. For every command that exists:
is it documented at all. Both directions matter — an undocumented command is a
gap, a documented-but-removed one is a lie.

Where the tool can run in the environment, diffing captured `--help` output
against the documentation is more reliable than reading source.

## 3. Configuration keys

**Source of truth:** the settings definition — `ext_conf_template.txt`,
`Configuration/Settings.yaml`, a JSON schema in `res/`, the config DTO.

Compare documented keys, types and defaults against the definition, in both
directions. Configuration is where drift concentrates, because adding an option
rarely feels like a documentation change at the time.

If the project ships a JSON schema, it is the source of truth and the
documentation should be checkable against it mechanically.

## 4. Install commands

**Source of truth:** the package name in the manifest, and the actual published
artifact.

The name in `composer require …` / `npm install …` / `brew install …` must match
the manifest. This breaks after a rename or a namespace move and is
embarrassing, because it is the very first thing a reader executes.

## 5. Badge targets

**Source of truth:** `.github/workflows/`.

Every `github/actions/workflow/status/…` badge names a workflow file. After a CI
restructure these badges point at files that no longer exist and render as
"invalid" or, worse, silently as passing. Verify each referenced workflow file
is present and that the branch parameter matches the default branch.

## 6. Documentation index versus reality

**Source of truth:** the contents of `docs/`.

Check both directions:

- every entry in the README `📚 Documentation` table resolves to a file
- every file in `docs/` appears in the table

The second direction is the one that fails — a page gets added and the index
never learns about it, so the page is effectively invisible.

This check is cheap and fully deterministic. Script it.

## 7. Links and anchors

**Tool:** `lychee` for external and relative links, or any link checker in CI.

Relative links break on file renames; anchors break on heading rewordings.
Neither shows up in review, because reviewers do not click.

## 8. Code examples

**Source of truth:** the code they reference.

Grep documented class names, method names and namespaces against the source.
Examples are copied forward across versions and are the least likely thing
anyone re-reads.

Check inside collapsed `<details>` blocks too. Content nobody expands is content
nobody notices has rotted, which makes accordions a reservoir of stale examples
unless the check is explicit about reaching them.

Where practical, promote examples to executable files under `examples/` and run
them in CI. An example that is tested cannot silently rot — this costs more up
front and eliminates the whole category.

## 9. Screenshots

**Heuristic:** flag any screenshot whose file mtime predates the last two
releases, or any UI change in the diff since the screenshot was committed.

Not a hard failure. But for an app, the screenshot *is* the pitch, and one
showing a two-versions-old interface undermines it.

## 10. The reader test

Not a check against the code — a check against the reader.

Give the README alone, with no repository access, to a fresh agent, and have it
attempt: install, configure, first successful use. Every point where it has to
guess is a gap.

This is the only step that finds omissions rather than contradictions. Everything
above compares two things that both exist; this one finds the thing that was
never written down because whoever wrote the README already knew it.

## Reporting

Report as findings with a source reference, never as prose:

```text
STALE   README.md:47      TYPO3 badge says 13.4 | 14.3, composer.json requires ^13.4 || ^14.0
MISSING docs/             routing:openapi command exists (Command/OpenApiCommand.php), undocumented
DEAD    README.md:112     docs/PERFORMANCE.md not found (renamed to performance.md?)
OK      README.md:22      composer require konradmichalik/typo3-routing matches manifest
```

Fix in the order above. A reader who follows a wrong version matrix loses an
afternoon; a reader who meets an inconsistent heading glyph loses nothing.
