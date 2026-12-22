---
sidebar_position: 4
---

# Development

## Setup

Local builds select the highest stable PHP release allowed by `composer.json` using the
shared Hoverkraft resolver. Docker is the only runtime required on the host. The
resolver revision comes from the existing `ci-github-php` workflow pins, so dependency
updates also apply to local builds. A checkout with consistent workflow pins is required
for automatic selection. Override the selection with `make PHP_VERSION=8.2 setup`; use
the same override for later commands. Without an override, commands use the local `dev`
image created by setup. Rebuild it to pick up newly available compatible releases. CI
automatically tests every compatible stable minor.

```sh
make setup
```

Renovate checks the Dockerfile on Fridays and on manual runs. It tracks the
PHP and Composer images, Debian packages and PCOV. The Dockerfile's default
PHP tag receives patch updates. When extending PHP support, update that tag
alongside the Composer constraint. Dependabot manages the other ecosystems.

## Running tests

```sh
make test
```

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
PHP API reference. After the checks pass, GitHub Pages deploys that build.
If the generated files changed, CI opens or updates a signed pull request on
`docs/update-website`. GitHub automatically squashes and merges the changes
after the required review and checks pass. Deployment does not wait for approval.
