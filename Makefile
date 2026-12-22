PROJECT_NAME ?= $(notdir $(CURDIR))
PHP_VERSION ?= $(if $(wildcard .php-version),$(shell cat .php-version))
IMAGE := $(PROJECT_NAME):$(or $(PHP_VERSION),dev)
RUN = docker run --rm --volume "$(CURDIR):/var/www/html"
COMPOSER = $(RUN) "$(IMAGE)" composer

.PHONY: help setup build-php install shell test lint ci

help: ## List available commands
	@awk -F ':.*## ' '/^[a-z-]+:.*## / {printf "  %-26s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

setup: build-php ## Build the development image and install dependencies
	@$(MAKE) --no-print-directory install

build-php: ## Select PHP from PHP_VERSION, .php-version or Composer
	@set -eu; version="$(PHP_VERSION)"; \
	if [ -z "$$version" ]; then \
		ref=$$(sed -nE 's|^ +uses: hoverkraft-tech/ci-github-php/\.github/workflows/continuous-integration\.yml@([0-9a-f]{40}).*|\1|p' .github/workflows/__checks.yml); \
		[ "$${#ref}" -eq 40 ] || { echo "Expected a single pinned PHP CI workflow" >&2; exit 1; }; \
		resolver=$$(docker build --quiet "https://github.com/hoverkraft-tech/ci-github-php.git#$$ref:actions/get-php-versions"); \
		version=$$(docker run --rm --user "$$(id -u):$$(id -g)" --volume "$(CURDIR)/composer.json:/project/composer.json:ro" "$$resolver"); \
	fi; \
	echo "Building $(IMAGE) with PHP $$version"; \
	docker build --tag "$(IMAGE)" --build-arg "PHP_TAG=$$version-cli-trixie" \
		--build-arg "UID=$$(id -u)" --build-arg "GID=$$(id -g)" .

install: ## Resolve dependencies for the selected PHP version
	@$(COMPOSER) update --prefer-dist --no-progress --no-interaction
	@$(COMPOSER) --working-dir=tools update --prefer-dist --no-progress --no-interaction
	@$(COMPOSER) check-platform-reqs

shell: ## Open a shell in the development image
	@$(RUN) -it "$(IMAGE)" bash

test: ## Run PHPUnit (ARGS='--filter ...' selects tests)
	@$(COMPOSER) test -- $(ARGS)

ci: lint test ## Run the local PHP checks

.PHONY: lint-fix php-cs-fixer rector phpstan php-cs-fixer-fix rector-fix

lint: php-cs-fixer rector phpstan ## Check code style, refactoring rules and types

php-cs-fixer rector phpstan:
	@$(COMPOSER) $@ -- $(ARGS)

lint-fix: ## Apply PHP CS Fixer and Rector changes
	@$(COMPOSER) php-cs-fixer:fix -- $(ARGS)
	@$(COMPOSER) rector:fix -- $(ARGS)

php-cs-fixer-fix rector-fix:
	@$(COMPOSER) $(patsubst %-fix,%:fix,$@) -- $(ARGS)

.PHONY: test-ci test-update generate-docs generate-snapshot generate-phpdoc

test-ci: test

test-update: ## Update PHPUnit snapshots
	@$(COMPOSER) test:update-snapshot -- $(ARGS)

generate-docs: ## Generate usage documentation
generate-snapshot: ## Generate the snapshot
generate-phpdoc: ## Generate the API reference
generate-docs generate-snapshot generate-phpdoc:
	@$(COMPOSER) $@ -- $(ARGS)
