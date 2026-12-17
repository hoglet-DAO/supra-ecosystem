# Deri V4 (Supra Move)

Closed-source-style ABI interfaces for the Deri V4 Move deployment on Supra.
Signatures and structs only; all function bodies `abort 0`. Not original source.

Deri V4 is multi-chain, but its Supra deployment is **Move**, not EVM:
- Upstream Move repo: `https://github.com/deri-protocol/deriprotocol-v4-supra`
  (branch `feat/coin-wrapper`, commit `125ba9165dbb6eaf0e8af87777253d9738c8147d`,
  2026-02-23; no license file observed).
- DefiLlama's Supra adapter (`DefiLlama-Adapters/projects/deri-v4/index.js`)
  calls mainnet view `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::vault::st_total_amount`
  for vault objects `0x9eea5363…6c894` and `0x4e49f1c8…42938d`.
- The mainnet package `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87`
  was verified via `GET https://rpc-mainnet.supra.com/rpc/v1/accounts/{address}/modules`
  (10 modules, matching the repo's module names) and ABIs fetched from
  `/rpc/v2/accounts/{address}/modules/{module}` (2026-12-16).

## Package

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `deri/` | `deri` | `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87` | 10: `iou`, `i256`, `vault`, `ltoken`, `ptoken`, `gateway`, `coin_wrapper`, `global_state`, `reward_store`, `safe_math256` |

## Docs and code

- https://deri.io · https://docs.deri.io/library/list-of-smart-contracts
  (EVM deployments on other chains; not the Supra Move package)
- https://github.com/deri-protocol/deriprotocol-v4-supra
- DefiLlama: https://defillama.com/protocol/deri-v4 (Supra chain listed)

## Extraction notes

- Interfaces were reconstructed from the mainnet ABI rather than copying the
  upstream repo source (no license file in the repo; attribution above).
- `gateway` is the main gateway/controller (23 structs / 54 functions);
  `vault` exposes `st_total_amount`, `st_amounts`, `get_balance`, `asset`,
  `transfer_total_asset_amount`; `i256` / `safe_math256` are signed-256 math
  helpers; `ltoken`/`ptoken`/`iou`/`coin_wrapper`/`global_state`/`reward_store`
  hold token/state interfaces.
- Cross-module types are rewritten to `deri::<module>::...`; `0x1::` framework
  types are rewritten to `supra_framework::`; `0x4::` token-object types keep
  the raw address. The repo's testnet deployment instructions do not change
  the verified mainnet address above.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.deri'
```

Expected: `onchain_count: 10`, `local_count: 10`, `missing: []`, `extra: []`.
