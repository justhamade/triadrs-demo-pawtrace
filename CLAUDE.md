# CLAUDE.md

Pawtrace is the triad-rs demo app, a standalone Cargo workspace that depends on the published
`triad-rs-*` crates. See [README.md](README.md).

- **Done** means `scripts/check.sh` exits 0 and prints `ALL CHECKS PASSED`.
- `pawtrace` is the pure domain: no async runtimes, web/IO or CLI crates (the check enforces it).
- Changing scenarios changes `pawtrace/triad.model.json`; regenerate with the command in
  `pawtrace/tests/snapshot.rs`.
- A triad-rs feature Pawtrace needs must be released on crates.io first; then bump every
  `triad-rs-*` version in the root `Cargo.toml` together.
