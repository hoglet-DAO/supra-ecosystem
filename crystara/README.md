# Crystara

Closed-source Move interfaces reconstructed from the mainnet ABI of the Crystara
package. Signatures and structs only; all function bodies `abort 0`. Not
original source.

The `Crystara-Markets` GitHub org publishes partial Move repos
(`BlindBoxMarketplaceV1`, `Crystara_Airdrop`, `Crystara-0x4IndexerViewModule`,
`Burn`) plus TypeScript tooling (`supra-multiwallet`, `supra_bcs_utility_hook`).
Those Move repos target testnet/test versions under the same publisher address
and do not match the full mainnet module set (for example the mainnet
`crystara_blindbox_v1`, `crystara_admin_blindbox_v1`, marketplace, LST and game
modules are absent upstream). All 11 mainnet modules were therefore
reconstructed from the on-chain ABI at
`GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module}`
(2026-12-16).

## Package

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `crystara/` | `crystara` | `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85` | 11: `gamev1`, `airdrop`, `utilsv1`, `burner_v1`, `formatsv1`, `object_query`, `lst_collection_v1`, `crystara_blindbox_v1`, `token0x3_marketplace_v1`, `token0x4_marketplace_v1`, `crystara_admin_blindbox_v1` |

## Protocol addresses

- Mainnet package / publisher: `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85`
- Upstream repo package address (`projectOwnerAdr`):
  `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85`
- Burn module README documents burn address
  `0x79052fe75cd54417d9f2c18be845342b9a49516e9b598fac730910c995e59f67`
  (an account/object, not a module package).

## Docs and code

- https://crystara.trade · https://docs.crystara.trade/
- https://github.com/Crystara-Markets/BlindBoxMarketplaceV1
  (Move; `BlindBoxAdmin` / `BlindBoxContract` test versions, no license file)
- https://github.com/Crystara-Markets/Crystara_Airdrop (Move `airdrop` + tests)
- https://github.com/Crystara-Markets/Crystara-0x4IndexerViewModule
  (Move `object_query`)
- https://github.com/Crystara-Markets/Burn (Move `burner_v1`)
- https://github.com/Crystara-Markets/supra_bcs_utility_hook (TypeScript)
- https://github.com/Crystara-Markets/supra-multiwallet (TypeScript)

## Extraction notes

- Mainnet module set verified by paginated
  `GET /rpc/v1/accounts/{address}/modules` (11 modules, one page plus empty
  cursor page). Upstream repos have no license file, so no upstream source was
  copied; interfaces are ABI-extracted.
- `crystara_blindbox_v1` is the main blind-box store/VRF purchase module (37
  structs / 85 functions); `crystara_admin_blindbox_v1` holds platform fee
  settings and decimal helpers; `token0x3_marketplace_v1` and
  `token0x4_marketplace_v1` are the Token v1 / Token Objects v2 marketplaces.
- `lst_collection_v1` (LST NFT collection) and `gamev1` (game evolution/staking)
  expose `public(friend)` helpers in addition to entry/view functions.
- `0x1::` framework types are rewritten to `supra_framework::`; `0x4::`
  token-object types and the dVRF `0x9672d464…0ea90ae::deposit::SupraVRFPermit`
  reference are kept as raw on-chain addresses (same convention as existing
  interfaces).
- Test-only upstream modules (`airdrop_tests`, etc.) are not included.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.crystara'
```

Expected: `onchain_count: 11`, `local_count: 11`, `missing: []`, `extra: []`.
