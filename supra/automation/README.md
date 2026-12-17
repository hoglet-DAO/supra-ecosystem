# Supra Automation Interfaces

- Mainnet module: `0x1::automation_registry` (Supra Framework, named address `supra_framework`).
- Local interface: `sources/automation_registry.move` — 53 exposed functions and 48 structs,
  matching the public mainnet ABI (`GET https://rpc-mainnet.supra.com/rpc/v2/accounts/0x1/modules/automation_registry`).
- Extracted from the on-chain ABI as a signature-only interface (`abort 0` bodies); no upstream
  source or license is claimed.
- Strict coverage exclusion: `scripts/protocol_addresses.json` records this address separately
  under `excluded_addresses` because `0x1` also hosts unrelated Supra Framework modules, so it is
  not part of the per-address strict coverage audit.
- Docs: https://docs.supra.com/automation · https://autofi.supra.com
