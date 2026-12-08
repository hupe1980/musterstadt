# CI sets this for every job. A local gate that does not deny warnings cannot
# reproduce a CI failure.
export RUSTFLAGS := "-D warnings"

default: ci

# Everything CI gates on, runnable locally (site aside).
ci: test lint deny

# Check the tools the recipes need.
doctor:
    #!/usr/bin/env bash
    set -uo pipefail
    for tool in cargo rustup just zola cargo-deny docker; do
        if command -v "$tool" >/dev/null; then echo "ok       $tool"; else echo "missing  $tool"; fi
    done
    rustup toolchain list | grep -q '^1.85.0' && echo "ok       rust 1.85.0 (MSRV)" || echo "missing  rustup toolchain install 1.85.0"

test:
    cargo test --locked
    cargo +1.85.0 test --locked

lint:
    cargo fmt --all -- --check
    cargo clippy --locked --all-targets -- -D warnings

fmt:
    cargo fmt --all

# Licences, advisories, sources (deny.toml).
deny:
    cargo deny check

# The documentation site (site/).
site:
    zola --root site build
