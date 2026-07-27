.PHONY: all build test install clean fmt vet help
.PHONY: build-% test-%

# Get all command directories
CMDS := $(wildcard cmd/*/)
BINS := $(notdir $(patsubst %/,%,$(CMDS)))

# Default target
all: build

# Build all binaries
build: $(BINS)

# Build specific binary (e.g., make build-wc)
build-%:
	go build -o ./$* ./cmd/$*

# Build all binaries
$(BINS):
	go build -o ./$@ ./cmd/$@

# Run all tests
test:
	go test ./...

# Run tests for specific utility (e.g., make test-wc)
test-%:
	go test ./cmd/$*/

# Install all binaries to $GOBIN
install:
	go install ./...

# Clean built binaries
clean:
	rm -f $(BINS)

# Format Go code
fmt:
	go fmt ./...

# Run Go vet
vet:
	go vet ./...

# Help
help:
	@echo "Available targets:"
	@echo "  make build     - Build all binaries"
	@echo "  make build-<name> - Build specific binary (e.g., make build-wc)"
	@echo "  make test      - Run all tests"
	@echo "  make test-<name> - Test specific utility"
	@echo "  make install   - Install all binaries to \$GOBIN"
	@echo "  make clean     - Remove built binaries"
	@echo "  make fmt       - Format Go code"
	@echo "  make vet       - Run Go vet"
	@echo ""
	@echo "Current utilities: $(BINS)"