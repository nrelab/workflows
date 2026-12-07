# Makefile for cognix/workflows
#
# Common targets:
#   make build   - build the TypeScript bundle and the Rust workspace
#   make test    - run Rust tests
#   make lint    - run cargo fmt check + clippy + tests (same as script/presubmit)
#   make clean   - remove build artifacts

BUILD_TS_DIR := build_ts
CARGO := cargo

.PHONY: all build build-ts build-rust test fmt lint clean

all: build

# Build TypeScript bundle (npm install is run automatically if needed)
build-ts: $(BUILD_TS_DIR)/package.json
	@if [ ! -d "$(BUILD_TS_DIR)/node_modules" ]; then \
		echo "Installing npm dependencies..."; \
		cd $(BUILD_TS_DIR) && npm install; \
	fi
	cd $(BUILD_TS_DIR) && npm run build

$(BUILD_TS_DIR)/package.json:
	@echo "Missing $(BUILD_TS_DIR)/package.json"
	@exit 1

# Build the Rust workspace (build.rs regenerates workflows from specs/)
build-rust:
	$(CARGO) build --workspace

build: build-ts build-rust

test:
	$(CARGO) test

fmt:
	$(CARGO) fmt --all

lint: fmt
	$(CARGO) clippy --tests -- -D warnings
	$(CARGO) test

clean:
	$(CARGO) clean
	rm -rf $(BUILD_TS_DIR)/dist
