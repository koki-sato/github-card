.DEFAULT_GOAL := help

.PHONY: build
build: ## Build application.
	go build -trimpath -ldflags "-s -w -X main.version=0.0.0" -o bin/

.PHONY: test
test: ## Test all packages.
	go test -cover -race ./...

.PHONY: fmt
fmt: ## Format all Go source codes.
	go fix ./...
	go tool golangci-lint fmt

.PHONY: lint
lint: ## Lint all Go source codes.
	go fix -diff ./...
	go tool golangci-lint run

.PHONY: lint-fix
lint-fix: ## Run golangci-lint and perform fixes
	go tool golangci-lint run --fix

.PHONY: lint-config
lint-config: ## Verify golangci-lint configuration
	go tool golangci-lint config verify

.PHONY: codegen
codegen: ## Generate code.
	go tool generate-github-colors
	$(MAKE) fmt

.PHONY: help
help: ## Show this help message.
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'
