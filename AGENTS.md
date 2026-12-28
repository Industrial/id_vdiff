# Agent instructions

id_vdiff is one small tool in its own repository: a crate (`id_vdiff`, library
and binary `vdiff`) and a flake (package, overlay, checks). It was
`rust/tools/vdiff` in Industrial/nixos-dotfiles. It is part of a set of `id_v*`
tools kept on each other's latest releases by
[equilibrium](https://github.com/Industrial/equilibrium).

Library consumers take it under its old name:
`vdiff = { package = "id_vdiff", version = "=0.1.0" }`. The store primitives
come from [id_vstore](https://github.com/Industrial/id_vstore) the same way
(`nix-store-core = { package = "id_vstore", … }`).

## Layout

| Path | What |
|------|------|
| `src/*.vlt` | The modules: closures, the report, versions, the program |
| `src/lib.rs`, `src/main.rs` | `include!`s of the generated Rust, and the entry point |
| `tests/fixtures` | Golden cases from real generations (`tests/gen-fixture.sh`) |
| `nix/package.nix` | The package, from `Cargo.lock` alone |
| `devenv.nix` | The development environment; `flake.nix` never imports it |

## Commands

```sh
devenv shell -- check       # fmt, clippy, tests, cargo package
devenv shell -- check-nix   # alejandra, nix flake check
devenv shell -- coverage    # cargo llvm-cov, then id_vcov check
devenv test                 # check and check-nix: the CI gate
```

## Rules

- Source is Voltaic (`.vlt`) on id_effect. No hand-rolled loops, timers or
  retries around effects.
- Voltaic and id_effect are pinned exactly (`=x.y.z`). id_effect must be the
  version id_vstore pins: types from two versions do not unify.
- The binary name `vdiff` and its `--json` report are an interface (vdeploy and
  the update notifier read them): change them only with their consumers.
- `Cargo.lock` is committed and is what Nix builds from. Never hand-edit it.
- Commits are conventional: equilibrium picks the next release version from them.

## Releases

A tag `vX.Y.Z` is a release. `publish.yml` checks the tag against Cargo.toml's
version, creates the GitHub Release, attaches the binary, .crate, SBOM and build
provenance, and publishes to crates.io. Flake consumers pin the tag
(`github:Industrial/id_vdiff/vX.Y.Z`), and equilibrium moves that pin.
