---
sidebar_position: 4
---

# Development

## Setup

Use Docker and Make, or reopen the repository in a Dev Container. The Dev
Container runs `make setup` automatically. On the host, start with the same
command. It builds the PHP image and resolves the local Composer dependencies.

```sh
make setup
make lint
make test
```

`make ci` runs lint and tests together after setup. Run `make help` to list
project commands and `make shell` to open a terminal in the PHP image.
Pass PHPUnit arguments with `make test ARGS='--coverage-text'`.

The default image uses the newest stable PHP version allowed by
`composer.json`. The resolver comes from the same commit as the PHP CI workflow
in `.github/workflows/__checks.yml`. Rerun setup to pick up a new patch.

For a specific runtime, use the same override during setup and testing.

```sh
make PHP_VERSION=8.2 setup
make PHP_VERSION=8.2 test
```

Renovate checks the Dockerfile on Fridays and on manual runs. It tracks the
PHP and Composer images, Debian packages and PCOV. The Dockerfile's default
PHP tag receives patch updates. When extending PHP support, update that tag
alongside the Composer constraint. Dependabot manages the other ecosystems.

## Testing the module

CI runs PHPUnit on every supported PHP minor. The package check loads the
installed module and verifies each template in a separate Composer project.
Use `make test-update` only when intentionally changing the snapshots.
Use `make generate-docs` to rebuild the documentation separately.

## Fix code linting

Super-Linter checks changed files on pull requests and the full tree on other
events. Repository checks also run CodeQL for GitHub Actions and verify action
pins. The linter rules live in `.github/linters/`. Markdownlint,
Prettier and textlint share one list of generated pages through the root ignore
files. HTMLHint checks Bootstrap fragments and PHPUnit verifies the snapshots.

PHP CI runs PHP CS Fixer, Rector and PHPStan on the highest compatible PHP
version. It checks `src/` at level 5 with the Laminas extension. The standalone
PHPStan and Psalm checks cover the module entry point, configuration, tests and
development scripts.

Run `make lint` to check PHP locally. Run the following to apply fixes.

```sh
make lint-fix
```

## Running CI scripts

```sh
make ci
```

## Publishing the site

On `main`, CI builds the site from the generated home page, usage examples and
PHP API reference. If these files are unchanged, GitHub Pages deploys the build
after CI passes.

When the files change, CI opens or updates a signed pull request on
`docs/update-website`. Review the changes so GitHub can squash and merge them.
Pages waits for the merge and all CI checks. If the merge is still pending after
30 minutes, CI fails and the published site stays unchanged. After the pull
request merges, run the main CI workflow again if deployment is still pending.
