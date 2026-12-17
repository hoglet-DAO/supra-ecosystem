# Solido Flow local wrapper (deprecated / unpublished)

This folder contains the local `cash_flow::flow` convenience wrapper
(`module cash_flow::flow` declared at `0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637`)
and its `interfaces.move` stubs (`ATMOS::liquidity_pool`, `ATMOS::atmos_entry`,
`SOLIDO::cdp_multi`).

**Legacy status:** `cash_flow::flow` is not present on Supra mainnet (the
`/rpc/v1/accounts/0x9176…3637/modules` list has 9 modules and none is `flow`).
It is kept, not deleted, as a deprecated local integration script reference.
The coverage checker reports it as `extra: ["flow"]` for `0x9176…3637`.

Flow's actual on-chain package modules live in `../vault/` (named address
`vault = 0x8184…f53c`: `vault_core`, `strategy_core`, `strategy_delegation`,
`strategy_staking`, `strategy_validator`). Cash/Grow modules live in `../cdp/`.
