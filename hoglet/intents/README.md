# Hoglet Intents

Interface stubs for the **Hoglet Intents V4** Move contracts: the single-chain
rail split into `base` + `core`, and the XChain rail. Signatures and structs
only, `abort 0` bodies; not original source. Attribution to Hoglet DAO; the
project has no LICENSE file and no implementation is redistributed here.

| Package | Local path | Named address | Testnet | Mainnet | Modules |
|---|---|---|---|---|---|
| Base (`hoglet_intents`) | `base/{mainnet,testnet}/` | `hoglet_intents` | `0x8770e5d4f121fe954bc2258b963c1da3bcd929b2ce909b216237004961d80d2f` (0 modules on chain yet) | `0x8770e5d4f121fe954bc2258b963c1da3bcd929b2ce909b216237004961d80d2f` (0 modules on chain yet) | `config`, `risk_config`, `risk_oracle`, `settlement_utils`, `solver_registry`, `token_profile`, `types` |
| Core (`hoglet_intents_core`) | `core/{mainnet,testnet}/` | `hoglet_intents_core` | `_` (project `0x0`, pending fresh deploy) | `_` (project `0x0`, pending fresh deploy) | `batch_auction`, `bcs_input`, `hook_registry`, `hook_vault`, `limit_orders`, `nonces`, `settlement`, `settlement_modes`, `twap`, `vault`, `vault_router` |
| XChain (`hoglet_intents_xchain`) | `xchain/{mainnet,testnet}/` | `hoglet_intents_xchain` | `_` (project `0x0`, pending fresh deploy) | `_` (project `0x0`, pending fresh deploy) | `xchain_config`, `xchain_leases`, `xchain_orders`, `xchain_payload`, `xchain_payout`, `xchain_recorder_bond`, `xchain_settle`, `xchain_solver_registry`, `xchain_vault` |

## V4 split and provenance

- Source project: `hoglet-intents/smart_contract/supra/` (`base`, `core`,
  `xchain`). V4 is split because of the ~64 KiB package limit and because
  `friend` cannot cross package addresses.
- `hook/` is no longer an active package: its modules (`hook_registry`,
  `hook_vault`, `vault_router`) are part of `core` in V4. Legacy sources under
  `smart_contract/supra/{core,hook,xchain}/legacy` are excluded.
- `base` now includes the risk/token-profile modules (`risk_config`,
  `risk_oracle`, `token_profile`) and the `dora_interface` dependency.
- `xchain` now depends on `hoglet_intents` (`base`), not `hoglet_intents_core`.
- The project `base/Move.toml` has concrete address `0x8770…0d2f` for both
  networks (not yet deployed: 0 modules on RPC). `core` and `xchain` use `0x0`
  placeholders in the project, mapped to `_` here. Legacy V3 testnet packages
  at `0xc555…`, `0x74c1…`, `0xe6a9…` are not represented by these V4 stubs.
- Stubs are derived from the project's testnet/mainnet V4 sources (identical
  between networks, except network headers).

## Dependencies

- `base` depends on `SupraFramework`, `dora_interface`
  (`Entropy-Foundation/dora-interface`, `rev = "master"`, `subdir = "supra/{net}/core"`,
  for `supra_oracle`), `hoglet_fa_aggregator` (`hoglet_agg` for `RouteStep`) and
  `amm`.
- `core` depends on `base` from this repo
  (`git = https://github.com/hoglet-DAO/supra-ecosystem.git`, `rev = "main"`,
  `subdir = "hoglet/intents/base/{mainnet,testnet}"`), plus `SupraFramework`,
  `hoglet_fa_aggregator`, `amm`, and `dfmm_framework` (`supra/POEL/{net}` from
  this repo).
- `xchain` depends on `base` from this repo
  (`subdir = "hoglet/intents/base/{mainnet,testnet}"`), plus `SupraFramework`
  and `amm`.

## Verification

```bash
# Local-dep simulation: base 7, core 11, xchain 9 modules on both networks
python3 scripts/move_dependency_graph.py
```

*Note: the local compile service does not allowlist
`github.com/Entropy-Foundation/dora-interface`; stubs were compiled with that
dependency temporarily removed because no public interface type references
`supra_oracle`.*
