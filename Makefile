ROBOT_CONFIG ?= robot.json
BINARY_NAME  ?= $(shell jq -r '.robot.name // "robot"' $(ROBOT_CONFIG))
TARGET       ?= $(shell go env GOOS)/$(shell go env GOARCH)

.DEFAULT_GOAL := help

.PHONY: build run test validate clean deploy help

build: ## Build standalone binary
	gorai build $(ROBOT_CONFIG) -o bin/$(BINARY_NAME) --target $(TARGET)

run: ## Run robot in development mode
	gorai run $(ROBOT_CONFIG)

test: ## Run tests
	go test ./...

validate: ## Validate robot configuration
	gorai validate $(ROBOT_CONFIG)

clean: ## Remove build artifacts
	rm -rf bin/

deploy: build ## Build and deploy to remote host (set DEPLOY_HOST)
	@if [ -z "$(DEPLOY_HOST)" ]; then echo "Set DEPLOY_HOST (e.g., make deploy DEPLOY_HOST=pi@raspberrypi)"; exit 1; fi
	scp bin/$(BINARY_NAME) $(DEPLOY_HOST):~/
	ssh $(DEPLOY_HOST) "chmod +x ~/$(BINARY_NAME)"

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'
