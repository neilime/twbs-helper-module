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

When the files change, the documentation bot opens or updates a signed pull
request on `docs/update-website` and requests a squash merge without manual
approval. Pages waits for the confirmed merge. If GitHub denies the merge or
the 30-minute wait expires, the published site stays unchanged.

### Configure the documentation bot

1. Install a private GitHub App on this repository. Grant it write access to
   contents and pull requests and read access to checks and commit statuses.
2. In the `github-pages` environment, set the `CI_BOT_APP_CLIENT_ID` variable
   and `CI_BOT_APP_PRIVATE_KEY` secret together. Restrict the environment to
   `main`. The shared action creates a short-lived token for this repository.
3. Create a [review ruleset](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#granting-bypass-permissions-for-your-branch-or-tag-ruleset)
   for `main` with one required approval and code owner reviews.
4. Give the app **For pull requests only** bypass access. If the owner is the
   only maintainer, give **Repository admin** the same access. Authors cannot
   approve their own pull requests.
5. Activate the ruleset and verify it before removing the duplicate approval
   and code owner requirements from classic branch protection. Keep the pull
   request, signature, check and conversation resolution rules separate.

Without the app, the workflow can publish an unchanged site. Its built-in
token cannot write documentation changes to the repository.
