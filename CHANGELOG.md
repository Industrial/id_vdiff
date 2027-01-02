# Changelog

## 0.1.4 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 3 dependencies to their latest releases (#10) (e015ef2)

## 0.1.3 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 3 dependencies to their latest releases (#7) (a9934da)

## 0.1.2 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 3 dependencies to their latest releases (#4) (2c7d627)

## 0.1.1 - 2026-12-29

- Voltaic 3.1.0 (from 0.3.0), the pin every id_v* crate uses. No behaviour change.

## 0.1.0 - 2026-12-28

First release, extracted from `rust/tools/vdiff` in Industrial/nixos-dotfiles
with its history. Binary and library keep the name `vdiff`; the store
primitives come from id_vstore 0.1.0.

- `vdiff [--json] [--db PATH] <old> <new>` and `vdiff --generations <profile>`:
  nvd's package diff, read from the store database.
