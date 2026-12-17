# Supra dVRF Interfaces

Supra L1 mainnet package address:
`supra_addr = 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae`

## Layout

- `supra/mainnet/` — Supra L1 interfaces: `deposit`, `supra_vrf` (pre-existing) plus
  `free_node`, `supra_util`, `teen_patti`.
- `supra/testnet/` — testnet mirror of the original `deposit`/`supra_vrf` interfaces.
- `aptos/` — Aptos deployment interfaces (unchanged).

## Mainnet coverage (2026-12-16)

- 5/5 mainnet modules are covered locally; `python3 scripts/check_interface_coverage.py`
  reports 0 missing and 0 extra for the package address.
- `free_node`, `supra_util`, and `teen_patti` were extracted from the public Supra mainnet
  module ABI (`GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module}`).
  They are closed-source signature-only interfaces (`abort 0` bodies); no upstream source or
  license is claimed. The pre-existing `deposit`/`supra_vrf` interface files were left unchanged.
