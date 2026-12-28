# Changelog

## 0.1.0 - 2026-12-28

First release, extracted from `rust/tools/vdiff` in Industrial/nixos-dotfiles
with its history. Binary and library keep the name `vdiff`; the store
primitives come from id_vstore 0.1.0.

- `vdiff [--json] [--db PATH] <old> <new>` and `vdiff --generations <profile>`:
  nvd's package diff, read from the store database.
