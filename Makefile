all: test

CILINT := $(shell command -v golangci-lint 2> /dev/null)

format:
ifndef GOIMPORTS
	$(error "golangci-lint is not available please install golangci-lint")
endif
	golangci-lint fmt

cilint:
ifndef CILINT
	$(error "golangci-lint is not available please install golangci-lint")
endif
	golangci-lint run --timeout 5m0s

test: cilint
	go test -cover ./...

.PHONY: format test
