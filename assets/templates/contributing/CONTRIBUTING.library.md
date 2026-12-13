<!--
Template: CONTRIBUTING.md for a PHP library or CLI tool
(references/contributing.md). H2 order is fixed. Delete sections that do not
apply. Project sections go between Run tests and Submit a pull request.
-->

# Contributing

## Requirements

- PHP {version} or higher
- Composer 2

## Preparation

```bash
git clone https://github.com/{owner}/{repo}.git
cd {repo}
composer install
```

## Run linters

```bash
composer lint               # all linters
composer fix                # fix what can be fixed
```

## Run static code analysis

```bash
composer sca
```

## Run migrations

```bash
composer migration
```

## Run tests

```bash
composer test
composer test:coverage      # report in .build/coverage/
```

## Submit a pull request

Open a pull request that references the issue it solves. When behaviour changes,
update the affected documentation in the same pull request. CI runs every check
above for all supported PHP versions, see [`.github/workflows`](.github/workflows).
