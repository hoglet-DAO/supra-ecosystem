# HelloTrade (HELLO DEX)

Interfaces for HelloTrade / HELLO DEX on Supra L1. All 24 modules are published
under a single mainnet package address; the interfaces are ABI-extracted stubs
(structs and function signatures, `abort 0` bodies), not original source.

| Network | Package address | Modules | Status |
|---|---|---|---|
| Mainnet | `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64` (`hellotrade`) | 24/24 | Live (verified via `rpc-mainnet.supra.com`, 2026-12-26) |
| Testnet | `_` (placeholder) | 24 stubs | Not deployed yet; fill the address when published |

## Modules by area

- **DEX / CLMM / routing:** `pool`, `router`, `clmm_math`, `full_math`,
  `tick_math`, `grad_pool`, `oracle`, `fee_engine`, `tax`, `vault`, `assets`.
- **Launchpad / launcher / premarket / sniper:** `launcher`, `launch_pool`,
  `fair_launch`, `studio`, `premarket`, `sniper`.
- **Liquidity, staking and vesting:** `lp_farm`, `staking`, `locker`, `vesting`,
  `referral`.
- **Math helpers:** `i32`, `i128`.

The launcher-related modules (`launcher`, `launch_pool`, `fair_launch`,
`studio`, `premarket`, `sniper`) live at the **same package address** as the
DEX modules, so they are kept in the same package folder rather than split into
a separate `launcher/` package; splitting would duplicate the same address and
break single-package coverage. They are grouped above for discoverability.

## Provenance

- No public Move source repository was found; all stubs are extracted from the
  mainnet ABI at `0x93cc…bb64` (378 exposed functions, 178 structs).
- Testnet sources are copies of the mainnet stubs with `hellotrade = "_"` in
  `testnet/Move.toml`, ready for the testnet deployment address.
- References: https://docs.hello.trade/ (HelloTrade general docs; Supra
  contract docs not found) and the DefiLlama HELLO DEX adapter
  (https://github.com/DefiLlama/DefiLlama-Adapters/tree/main/projects/hello-dex).
