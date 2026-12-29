#!/usr/bin/env bash
# The one command CI and agents run. Exits non-zero on the first failure.
# Set TRIAD_TEST_DATABASE_URL to also run the Postgres test.
set -euo pipefail
cd "$(dirname "$0")/.."
unset TRIAD_UPDATE # a leaked variable would make the snapshot tests rewrite instead of compare
cargo fmt --all --check
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo test --workspace --locked

# The pure domain crate must stay free of async runtimes, web/IO crates and CLI crates.
DENY='^(tokio|async-|futures|sqlx|axum|reqwest|hyper|tower|clap|smol|mio|ureq|triad-cli|triad-rs-cli)[a-z0-9_-]* '
if cargo tree -p pawtrace --locked --edges normal --prefix none | grep -E "$DENY"; then
  echo "pawtrace must not depend on async runtimes, web/IO crates, CLI crates or triad-cli" >&2
  exit 1
fi
echo "ALL CHECKS PASSED"
