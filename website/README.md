# Documentation site

This site uses [Docusaurus 3](https://docusaurus.io/) with the `faster` build
pipeline and v4 migration flags.

## Installation

```bash
npm ci
```

## Local Development

```bash
npm start
```

This starts a local development server with live reload.

## Typecheck

```bash
npm run typecheck
```

## Build

```bash
npm run build
```

This generates the static site in the `build` directory.

## Deployment

The [main workflow](../.github/workflows/main-ci.yml) deploys the site to
GitHub Pages after CI passes and any generated documentation changes have
merged. See [Publishing the site](docs/development.md#publishing-the-site)
for the bot setup.
