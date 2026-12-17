# supWARs

Closed-source Move interfaces reconstructed from mainnet ABIs. Signatures and
structs only; all function bodies `abort 0`. Not original source.

## Packages

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `escrow/` | `escrow` | `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b` (Escrow / Play) | 6: `cycle`, `escrow`, `up_down`, `draft_wars`, `custom_cups`, `spread_wars` |
| `floor/` | `floor` | `0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61` (Floor) | 2: `arb`, `pad` |
| `dex/` | `dex` | `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48` (WARs DEX / raise) | 23: `otc`, `grid`, `pool`, `coins`, `loans`, `raise`, `basket`, `bundle`, `orders`, `router`, `fee_usd`, `migrate`, `nft_otc`, `rewards`, `zap_out`, `burnlock`, `wars_pool`, `from_atmos`, `fix_and_add`, `from_dexlyn`, `launch_pool`, `oracle_pool`, `iasset_rewards` |

## Protocol addresses

- House token (FA): `0xb50c07698cec3f5d967ab9b295321ae02401b5d9d23b468810b0ac1f89dc3602`
- Operator: `0x817356da79f3cd562efbb4460d170dde26b75699e927ed4a0ee720441b42daae`
- Treasury: `0x50987fc421cea6441a68ba97f04bea9b892e02364e6c461fee7f750feb6ed540`
- Testnet Floor / DEX: `0x91f7cccc9b6924d3b38d0c6c77b7037ed373ebd1ca3f1452c7c5f051c6eac3b2`

## Docs

- https://supwars.fun
- https://play.supwars.fun/docs
- https://floor.supwars.fun/docs/developers

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.supwars'
```

Expected: `missing: []` for all three addresses (31 modules total).
