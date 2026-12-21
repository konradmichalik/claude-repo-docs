#!/usr/bin/env bash
# A CLI tool whose README has grown to 191 lines with four reference tables
# (output shapes, comment filters, check logs, re-request behaviour) and one
# task-style section on requesting a re-review. Nothing exists under docs/.
set -euo pipefail

mkdir -p bin

cat > composer.json <<'EOF'
{
  "name": "acme/revkit",
  "type": "library",
  "bin": ["bin/revkit"],
  "require": { "php": "^8.2" }
}
EOF

printf '#!/usr/bin/env php\n<?php\n' > bin/revkit

cat > README.md <<'EOF'
# revkit

revkit reads pull and merge request reviews from GitHub and GitLab and prints
them in a shape an agent or a script can work with. It filters comments, reads
CI check logs and re-requests reviews once comments are resolved.

## ✨ Features

- Unresolved review comments from GitHub and GitLab in one format
- Filters by author, state, file and age
- CI check logs for the failing job only
- Re-request a review after all threads are answered

## 🔥 Installation

### Requirements

- PHP 8.2 or higher
- `gh` or `glab` authenticated for the repository

### Composer

```bash
composer global require acme/revkit
```

## 🚀 Quick start

```bash
revkit comments --unresolved
```

## ⚡ Usage

revkit has four commands: `comments`, `checks`, `rerequest` and `status`.
Every command detects the platform from the git remote.

### Output shapes

Every command prints one of these shapes. `--format` picks the shape.

| Format | Shape | Fields | Use case |
| --- | --- | --- | --- |
| `text` | One block per thread | author, file, line, body | Reading in a terminal |
| `json` | Array of threads | id, author, path, line, body, state, url | Scripts |
| `jsonl` | One thread per line | id, author, path, line, body, state, url | Streaming into an agent |
| `markdown` | One list item per thread | author, file link, body | Pasting into an issue |
| `github` | Workflow annotations | path, line, body | GitHub Actions |
| `gitlab` | Code Quality report | fingerprint, path, line, description | GitLab merge request widget |
| `count` | A single number | none | Shell conditions |
| `ids` | One id per line | id | Piping into `rerequest` |

`json` and `jsonl` always include `url`, so a script can link back to the
thread. `text` truncates bodies longer than 500 characters unless `--full` is
passed.

Example for `json`:

```json
[
  {
    "id": "PRRT_kwDOA1",
    "author": "reviewer-one",
    "path": "src/Parser.php",
    "line": 42,
    "body": "This loop runs twice for empty input.",
    "state": "unresolved",
    "url": "https://github.com/acme/app/pull/7#discussion_r1"
  }
]
```

### Comment filters

`revkit comments` accepts these filters. They combine with AND.

| Filter | Value | Default | Effect |
| --- | --- | --- | --- |
| `--unresolved` | flag | off | Only threads not marked resolved |
| `--resolved` | flag | off | Only resolved threads |
| `--author` | login | all | Only threads started by this login |
| `--not-author` | login | none | Exclude threads started by this login |
| `--bots` | flag | off | Include bot comments such as CodeRabbit |
| `--path` | glob | all | Only threads on matching files |
| `--since` | duration | none | Only threads newer than `2h`, `3d` |
| `--outdated` | flag | off | Include threads on outdated diffs |
| `--mine` | flag | off | Only threads where you are mentioned |
| `--limit` | int | 100 | Stop after this many threads |

Filters on resolved state need GraphQL on GitHub. On GitLab they use the
discussions API, which marks a thread resolved only when every note in it is
resolved.

Example:

```bash
revkit comments --unresolved --not-author dependabot --path 'src/**'
```

### Check logs

`revkit checks` reads CI results for the head commit.

| Option | Value | Default | Effect |
| --- | --- | --- | --- |
| `--failed` | flag | on | Only failed checks |
| `--all` | flag | off | Every check, including passed ones |
| `--log` | flag | off | Print the log of each failed job |
| `--tail` | int | 200 | Lines of log to print per job |
| `--grep` | regex | none | Only log lines matching the pattern |
| `--wait` | flag | off | Wait until all checks finish |
| `--timeout` | duration | 20m | Give up waiting after this long |

Logs are fetched per job, not per workflow, so a matrix with twelve jobs and
one failure prints one log. GitLab job logs older than the retention period are
reported as missing instead of empty.

Example:

```bash
revkit checks --log --tail 80 --grep 'FAIL|Error'
```

### Re-request behaviour

`revkit rerequest` asks reviewers to look again. What it does depends on the
platform and on the reviewer.

| Situation | GitHub | GitLab |
| --- | --- | --- |
| Human reviewer, all threads answered | Re-requests the review | Sets the reviewer again |
| Human reviewer, open threads left | Refuses, lists the open threads | Refuses, lists the open threads |
| Bot reviewer (CodeRabbit) | Posts `@coderabbitai review` | Posts `@coderabbitai review` |
| Reviewer left the organisation | Skips, prints a warning | Skips, prints a warning |
| Draft pull request | Refuses unless `--draft-ok` | Refuses unless `--draft-ok` |
| No reviewers assigned | Uses CODEOWNERS | Uses approval rules |

`--force` skips the open-thread check. `--dry-run` prints what would happen.

### Request a re-review after fixing comments

1. Push your fixes.
1. Reply to every thread you addressed.
1. Run `revkit comments --unresolved` and check that the list is empty.
1. Run `revkit rerequest`.
1. Watch `revkit status` until the reviewer responds.

### Configuration file

A `.revkit.yaml` in the repository root sets defaults for every command.

```yaml
format: jsonl
comments:
  bots: true
checks:
  tail: 120
```

Command-line options override the file. Unknown keys are an error.

### Status

`revkit status` prints one line: review state, check state and the number of
unresolved threads.

```text
changes requested · checks failing (1/12) · 3 unresolved
```

## 🔧 Environment

| Variable | Effect |
| --- | --- |
| `REVKIT_PLATFORM` | Force `github` or `gitlab` instead of detecting |
| `REVKIT_FORMAT` | Default for `--format` |
| `REVKIT_NO_COLOR` | Disable colours in `text` output |

## 🐛 Troubleshooting

- **"not authenticated"**: run `gh auth login` or `glab auth login`.
- **Empty output on GitLab**: the token needs the `read_api` scope.
- **Rate limited**: wait, or pass `--limit` to fetch fewer threads.

## 🧑‍💻 Contributing

Issues and pull requests are welcome. Run `composer test` before opening one.

## ⭐ License

MIT. See [LICENSE](LICENSE).
EOF

test "$(wc -l < README.md | tr -d ' ')" -eq 191
