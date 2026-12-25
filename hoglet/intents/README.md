# Hoglet Intents

Interface stubs for the **Hoglet Intents** Move contracts (single-chain intents
and limit orders, hook rail, and XChain rail). Signatures and structs only,
`abort 0` bodies; not original source. Attribution to Hoglet DAO; the project
has no LICENSE file and no implementation is redistributed here.

| Package | Local path | Named address | Testnet | Mainnet | Modules |
|---|---|---|---|---|---|
| Core (`hoglet_intents`) | `core/{mainnet,testnet}/` | `hoglet_intents` | `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f` (10/10 modules on chain, 2026-12-25) | `_` (not deployed) | `config`, `limit_orders`, `nonces`, `settlement`, `settlement_modes`, `settlement_utils`, `solver_registry`, `twap`, `types`, `vault` |
| Hook rail (`hoglet_intents_hook`) | `hook/{mainnet,testnet}/` | `hoglet_intents_hook` | `_` (not deployed) | `_` (not deployed) | `hook_registry`, `hook_vault`, `vault_router` |
| XChain rail (`hoglet_intents_xchain`) | `xchain/{mainnet,testnet}/` | `hoglet_intents_xchain` | `_` (not deployed) | `_` (not deployed) | `xchain_config`, `xchain_leases`, `xchain_orders`, `xchain_payload`, `xchain_settle`, `xchain_solver_registry`, `xchain_vault` |

## Provenance and status

- Source project: `hoglet-intents/smart_contract/` (`core`, `hook`, `xchain`);
  `core/legacy/` and `xchain/legacy/` (old flex/hybrid/DCA packages) are not
  included here.
- `core/testnet` stubs were extracted from the Supra testnet ABI at
  `0xc555f2…decb2f` (10 modules). `core/mainnet` and all `hook`/`xchain` stubs
  were derived from the project's mainnet/testnet sources because those
  packages are not deployed yet. The current core source adds
  `types::e_invalid_unbond_cooldown`, which is not in the deployed testnet ABI.
- In the project, `hook/testnet/Move.toml` has a fresh address
  `0x74c11eb61ff084621b396c4096dc57d9a05ef82a7ef9c07a899620ba64c635e2` and
  `xchain` has `0x0`, but RPC reports 0 modules at both; the addresses here are
  `_` placeholders to fill when deployed.
- The legacy 9-module core deployment at `0x27c244…3b1b` (former
  `smart_contract/core/legacy`) is documented for history only and not covered
  by this folder.
- Dependencies: `core` depends on `SupraFramework`, `hoglet_fa_aggregator`
  (for `hoglet_agg::types::RouteStep`) and `amm`; `hook` depends on `amm` plus
  `hoglet_intents`; `xchain` depends on `amm` plus `hoglet_intents_hook`.
  Sibling packages are consumed from this repo with
  `git = https://github.com/hoglet-DAO/supra-ecosystem.git`, `rev = "main"` and
  `subdir = "hoglet/intents/{core,hook}/{mainnet,testnet}"`, matching the other
  interface packages here. Because `hook/mainnet` depends on `core/mainnet` and
  `xchain/*` depends on `hook/*`, their placeholder addresses must be filled
  (and the repo pushed) before those packages compile.

## Verification

```bash
# compile all six packages (placeholders need a temporary address override)
python3 scripts/move_dependency_graph.py
```
