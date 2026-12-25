# build-scripts

Shared GitHub Actions workflow for building native Android (`aarch64-linux-android24`, Bionic/NDK) GCC toolchains via Canadian cross.

## Files

- `.github/workflows/build.yml`: Reusable `workflow_call` workflow
  - `target` (required): `avr`, `xtensa-esp-elf`, or `riscv32-esp-elf`
  - `ct_ng_ref` (optional): `crosstool-NG` git tag/branch (defaults to the target's pinned version)
- `android.config`: crosstool-NG Canadian-cross configuration (`aarch64-linux-android`, static `libstdc++`, GCC plugins enabled)
- `rust-android.sh`: Patches `map_triplet_to_rust` in crosstool-NG for `aarch64-linux-android`
