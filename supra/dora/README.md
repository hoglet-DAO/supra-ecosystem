# DORA Oracle Interfaces

Supra L1 mainnet package address:
`supra_oracle = 0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150`

## Layout

- `supra/mainnet/core/` — Supra L1 core interfaces (`supra_oracle_hcc`, `supra_oracle_indices`, `supra_oracle_pull`, `supra_oracle_storage`, `supra_price_feed`, `price_aggregator`, `supra_oracle_verifier`, `merkle_tree`, `bcs`, `enumerable_map*`, `enumerable_set*`, `ring_buffer`).
- `supra/mainnet/utils/` — `utils` native interface.
- `supra/testnet/` — testnet mirror of the original core/utils interfaces.
- `aptos/`, `sui/`, `movement_m1/`, `movement_m2/` — non-Supra-L1 DORA interfaces (unchanged).

## Mainnet coverage (2026-12-16)

- 15/15 mainnet modules are covered locally; `python3 scripts/check_interface_coverage.py` reports 0 missing and 0 extra for the package address.
- Modules added in this pass were extracted from the public Supra mainnet module ABI
  (`GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module}`):
  `bcs`, `enumerable_map`, `enumerable_map_ring`, `enumerable_set`, `enumerable_set_ring`,
  `merkle_tree`, `price_aggregator`, `ring_buffer`, `supra_oracle_verifier`, `supra_price_feed`.
- Those new files are closed-source signature-only interfaces (`abort 0` bodies), preserving
  ABI structs and public/entry/view signatures. No upstream source or license is claimed for
  them; the pre-existing `supra_oracle_*`/`utils` interface files were left unchanged.
