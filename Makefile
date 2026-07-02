MAKEFILE_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
MAKEFILE_DIR := $(dir $(MAKEFILE_PATH))

GREEN  := $(shell tput -Txterm setaf 2)
YELLOW := $(shell tput -Txterm setaf 3)
WHITE  := $(shell tput -Txterm setaf 7)
CYAN   := $(shell tput -Txterm setaf 6)
RESET  := $(shell tput -Txterm sgr0)

.DEFAULT_GOAL := help
.PHONY: help

## Build:
getoptions-cmd:
	@echo "+$@"
	@echo -e "\n+ Generating argument parser configuration..."
	@gengetoptions embed -w $(MAKEFILE_DIR)/src/smloader.sh

# SC2004 (style): $/${} is unnecessary on arithmetic variables:
# 	https://github.com/ko1nksm/getoptions/issues/66
getoptions-sed:
	@sed -i \
		-e 's/\$$OPTIND - \$$#/OPTIND - \$$#/g' \
		$(MAKEFILE_DIR)/src/smloader.sh

gengetoptions: getoptions-cmd format getoptions-sed ## Generate argument parser configuration

## Test:
format: ## Format shell scripts with `shfmt` and `altshfmt`
	@echo "+ $@"
	@echo -e "\n+ Running shfmt..."
	@shfmt --write $(MAKEFILE_DIR)/src/
# 	@echo -e "\n+ Running altshfmt..."
# 	@$(MAKEFILE_DIR)/scripts/altshfmt -w -ln=posix spec/

lint: ## Check code style with `shellcheck`
	@echo "+ $@"
	@echo -e "\n+ Running shellcheck..."
	@shellcheck **/*.sh

## Release:
bump: ## Bump semantic version based on the git log and generate changelog
	@echo "+ $@"
	@echo -e "\n+ Running cz bump..."
	@git config --local core.commentChar ";"
	@(current_version="$$(cz version --project)" \
		&& next_version="$$(cz bump --get-next --yes)" \
		&& if [ "$$current_version" != "0.0.1" ]; then changelog_start_rev="--start-rev $${current_version}"; fi \
		&& short_changelog="$$(eval cz changelog --dry-run --extra 'create_short_changelog=true' --unreleased-version "$$next_version" "$$changelog_start_rev")" \
		&& cz changelog --unreleased-version "$$next_version" \
		&& cz bump --annotated-tag-message "$$short_changelog" --yes \
		&& git push \
		&& git push origin tag "$$next_version") || (git config --local core.commentChar "auto" && exit 1)
	@git config --local core.commentChar "auto"

pre-commit: ## Configure pre-commit and run on all the files in the repo
	@echo "+ $@"
	@echo -e "\n+ Running pre-commit hooks..."
	@pre-commit install --install-hooks
	@pre-commit run --all-files

## Help:
help: ## Show this help
	@echo 'Usage:'
	@echo '  ${YELLOW}make${RESET} ${GREEN}<target>${RESET}'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} { \
		if (/^[a-zA-Z_-]+:.*?##.*$$/) {printf "    ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2} \
		else if (/^## .*$$/) {printf "  ${CYAN}%s${RESET}\n", substr($$1,4)} \
		}' $(MAKEFILE_LIST)
