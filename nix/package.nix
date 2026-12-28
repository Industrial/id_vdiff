# vdiff as a Nix package (buildRustPackage, dependencies vendored from the
# checked-in Cargo.lock, id_vstore among them). build.rs compiles src/*.vlt with
# Voltaic as a library, so no voltaic binary is needed here.
{
  lib,
  rustPlatform,
}: let
  manifest = (lib.importTOML ../Cargo.toml).package;
in
  rustPlatform.buildRustPackage {
    pname = "vdiff";
    inherit (manifest) version;

    src = lib.fileset.toSource {
      root = ../.;
      fileset = lib.fileset.unions [
        ../Cargo.toml
        ../Cargo.lock
        ../build.rs
        ../src
        # The golden cases the tests read (src/golden.vlt).
        ../tests/fixtures
      ];
    };

    cargoLock.lockFile = ../Cargo.lock;

    # rusqlite (through id_vstore's db) is built with its bundled SQLite.
    # nixpkgs' cargoUseSystemLibs hook would have libsqlite3-sys link a system
    # libsqlite3 that is not in the build inputs (`ld: cannot find -lsqlite3`);
    # build the vendored sources instead.
    dontCargoUseSystemLibs = true;

    # The tests run here. The ones that read this machine's /nix/var/nix/db or
    # /run/current-system find neither in the sandbox and pass vacuously; the
    # golden cases need no store.
    doCheck = true;

    meta = {
      inherit (manifest) description;
      homepage = manifest.repository;
      license = lib.licenses.mit;
      mainProgram = "vdiff";
      platforms = lib.platforms.linux;
    };
  }
