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

Each successful build uploads the site as a workflow artifact. Download it
from the CI run to review the generated pages before merging a pull request.

Only `main` deploys to GitHub Pages. If the generated home page, usage examples
and PHP API reference are unchanged, deployment starts as soon as CI passes.

When the files change, the bot signs the commit, opens or updates the pull
request from `docs/update-website` and immediately requests a squash merge.
Pages deploys only after GitHub confirms the merge. If GitHub blocks the
merge, the job fails and the published site stays unchanged.

### Configure the documentation bot

1. Add this repository to the selected repositories for the private
   `neilime-ci` GitHub App. It needs write access to contents and pull requests.
2. In the `github-pages` environment, set the `CI_BOT_APP_CLIENT_ID` variable
   and `CI_BOT_APP_PRIVATE_KEY` secret together. Restrict the environment to
   `main`. The shared action creates a short-lived token for this repository.
3. Give the app **For pull requests only** bypass access on a dedicated
   [review ruleset](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/creating-rulesets-for-a-repository#granting-bypass-permissions-for-your-branch-or-tag-ruleset)
   for `main`. Keep the pull request requirement, signed commits, CodeQL,
   code quality and conversation resolution outside the app's bypass.
4. Verify the review rules and maintainer access on both `main` and `4.x`
   before removing duplicate approval requirements from their shared ruleset.

Without the app, the workflow can publish an unchanged site. Its built-in
token cannot write documentation changes to the repository.
