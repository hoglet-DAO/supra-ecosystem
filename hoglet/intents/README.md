# Hoglet Intents

Interface stubs for the **Hoglet Intents V4** Move contracts: the single-chain
rail split into `base` + `core`, and the XChain rail. Signatures and structs
only, `abort 0` bodies; not original source. Attribution to Hoglet DAO; the
project has no LICENSE file and no implementation is redistributed here.

| Package | Local path | Named address | Testnet | Mainnet | Modules |
|---|---|---|---|---|---|
| Base (`hoglet_intents`) | `base/{mainnet,testnet}/` | `hoglet_intents` | `_` (V4 fresh deploy pending) | `_` (V4 fresh deploy pending) | `config`, `settlement_utils`, `solver_registry`, `types` |
| Core (`hoglet_intents_core`) | `core/{mainnet,testnet}/` | `hoglet_intents_core` | `_` (V4 fresh deploy pending) | `_` (V4 fresh deploy pending) | `hook_registry`, `hook_vault`, `limit_orders`, `nonces`, `settlement`, `settlement_modes`, `twap`, `vault`, `vault_router` |
| XChain (`hoglet_intents_xchain`) | `xchain/{mainnet,testnet}/` | `hoglet_intents_xchain` | `_` (V4 fresh deploy pending) | `_` (V4 fresh deploy pending) | `xchain_config`, `xchain_leases`, `xchain_orders`, `xchain_payload`, `xchain_settle`, `xchain_solver_registry`, `xchain_vault` |

## V4 split and provenance

- Source project: `hoglet-intents/smart_contract/supra/` (`base`, `core`,
  `xchain`). V4 is split because of the ~64 KiB package limit and because
  `friend` cannot cross package addresses: `base` holds `types`, `config`,
  `solver_registry` and `settlement_utils`; `core` holds the vault, router,
  hook rail, settlement, limit orders and TWAP modules; `xchain` is the
  unified XChain rail ported to `hoglet_intents_core::hook_registry`.
- `hook/` is no longer an active package: its modules (`hook_registry`,
  `hook_vault`, `vault_router`) are part of `core` in V4. Legacy sources under
  `smart_contract/supra/{core,hook,xchain}/legacy` are excluded.
- V4 has not been deployed fresh yet: the project `Move.toml` uses `0x0` for
  `core`/`xchain` and still carries the V3 `0xc555…` address for `base`. Per
  the V4 design, `0xc555…` must not be reused for V4 (it is the old V3
  single-chain package), so all three packages use `_` placeholders here until
  the fresh addresses are published. The old V3 testnet deployments
  (`0xc555…` 10 modules, `0x74c1…` hook, `0xe6a9…` xchain) are not represented
  by these V4 stubs.
- Stubs are derived from the project's testnet/mainnet V4 sources (identical
  between networks, except network headers).

## Dependencies

- `base` depends on `SupraFramework`, `hoglet_fa_aggregator` (`hoglet_agg` for
  `RouteStep`) and `amm`.
- `core` depends on `base` from this repo
  (`git = https://github.com/hoglet-DAO/supra-ecosystem.git`, `rev = "main"`,
  `subdir = "hoglet/intents/base/{mainnet,testnet}"`), plus `SupraFramework`,
  `hoglet_fa_aggregator`, `amm`, and `dfmm_framework` (`supra/POEL/{net}` from
  this repo).
- `xchain` depends on `core` from this repo
  (`subdir = "hoglet/intents/core/{mainnet,testnet}"`), plus `SupraFramework`
  and `amm`.

## Verification

```bash
# Servicio de compilación (con deps locales): base 4, core 9, xchain 7 módulos
python3 scripts/move_dependency_graph.py
```
