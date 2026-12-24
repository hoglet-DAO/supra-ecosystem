# Supra Automation Interfaces

- Mainnet module: `0x1::automation_registry` (Supra Framework, named address `supra_framework`).
- Local mirror: `sources/automation_registry.move` is copied verbatim from the open-source
  upstream file `aptos-move/framework/supra-framework/sources/automation_registry.move` in
  `Entropy-Foundation/aptos-core` at `rev = "dev"` (fetched 2026-12-16).
- **Reference-only mirror:** the authoritative module ships with the `SupraFramework`
  dependency; this folder is not intended to be built or published as an independent package
  (it intentionally declares no local `[addresses]` and duplicates the framework module in a
  build graph otherwise).
- License/attribution: Apache-2.0 (see `LICENSE`, copied from the `aptos-core` repository root);
  the upstream file retains its Supra copyright header.
- Mainnet ABI cross-check: the upstream file defines `0x1::automation_registry` and contains all
  53 exposed functions and 48 structs reported by
  `GET https://rpc-mainnet.supra.com/rpc/v2/accounts/0x1/modules/automation_registry`.
- Strict coverage exclusion: `scripts/protocol_addresses.json` records this address separately
  under `excluded_addresses` because `0x1` also hosts unrelated Supra Framework modules, so it is
  not part of the per-address strict coverage audit.
- Docs: https://docs.supra.com/automation · https://autofi.supra.com

> This package is a reference-only mirror of `0x1::automation_registry`; it does not compile standalone because the Supra framework already defines that module.
