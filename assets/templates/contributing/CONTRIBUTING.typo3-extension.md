<!--
Template: CONTRIBUTING.md for a TYPO3 extension (references/contributing.md).
H2 order is fixed. Delete sections that do not apply. Project sections
(Performance benchmark, Releasing, Design rules) go between TYPO3 Setup and
Submit a pull request. Over ~150 lines, move them to docs/development/ and
list them here in a table.
-->

# Contributing

## Requirements

- [DDEV](https://ddev.readthedocs.io/en/stable/)

## Preparation

```bash
git clone https://github.com/{owner}/{repo}.git
cd {repo}
ddev start
ddev composer install
```

## Run linters

```bash
ddev composer cgl lint      # all linters
ddev composer cgl fix       # fix what can be fixed
```

## Run static code analysis

```bash
ddev composer cgl sca
```

## Run migrations

```bash
ddev composer cgl migration
```

## Run tests

```bash
ddev composer test:unit
ddev composer test:functional
```

## TYPO3 Setup

```bash
ddev install all            # one instance per supported TYPO3 version
ddev launch
```

## Submit a pull request

Open a pull request that references the issue it solves. When behaviour changes,
update the affected documentation in the same pull request. CI runs every check
above, see [`.github/workflows`](.github/workflows).
