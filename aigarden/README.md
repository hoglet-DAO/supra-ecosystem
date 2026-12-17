# AI Garden

Closed-source Move interfaces reconstructed from the mainnet ABIs of AI
Garden's collection mint, paid-feature and marketplace packages. Signatures and
structs only; all function bodies `abort 0`. Not original source.

AI Garden's litepaper (`https://docs.aigarden.art`, updated 2026-09-19) states
that every launched collection runs on Supra Move VM (with a Solana lane still
in development). The public frontend bundle
(`https://aigarden.art/assets/index-n-p24l3S.js`) maps each collection and
marketplace to its Supra package address and module name. All 10 package
addresses were confirmed on mainnet via
`GET https://rpc-mainnet.supra.com/rpc/v1/accounts/{address}/modules` and ABIs
fetched from `/rpc/v2/accounts/{address}/modules/{module}` (2026-12-16). Each
address currently exposes exactly one module.

## Packages

| Folder / source | Named address | Mainnet package | Module |
|---|---|---|---|
| `sources/kaibutsu_mint.move` | `kaibutsu_mint` | `0xc926abc12a95fde7fa115d93988656b00fbc377ad1b185c76b90d1acca8ae0f1` | `KaibutsuMint` |
| `sources/mamoru_mint.move` | `mamoru_mint` | `0x305f1e2e9bb0198465af1ab9a67da7a53072ba6596efb6640fe7096847e1ad28` | `MamoruMint` |
| `sources/tiny_legends_mint.move` | `tiny_legends_mint` | `0xc13ec4f7b8e31667cb279f07234980bee143da3f3327b300d198fba3fdd105de` | `TinyLegendsMint` |
| `sources/yomikai_relics_mint.move` | `yomikai_relics_mint` | `0x185748fca8e878ad8ec221ad07519c6941261c89ed601706e308ec0fd4d65503` | `YomikaiRelicsMint` |
| `sources/dream_protocol_mint.move` | `dream_protocol_mint` | `0x6d30bcc06fe94c524236f2870072df07f399253f6628057fc4dd38e8f8d3b5b7` | `DreamProtocolMint` |
| `sources/fractured_echo_mint.move` | `fractured_echo_mint` | `0xc0c0ea9b2c001c7807c19ef41017ab1c9974ed5ec494e5e5b18cb14d848ce13b` | `FracturedEchoMint` |
| `sources/postcards_mint.move` | `postcards_mint` | `0x43b5b27e268cbf24116d96f483077a7be9e0b8b674b88c6e16efa50c077b4f55` | `PostcardsMint` |
| `sources/tiny_legends_paid_features.move` | `tiny_legends_paid_features` | `0x4dda7f4c66c969a1a10cd515a7837ed4b46623ac1550cb493eebd24e24be7f29` | `PaidFeaturesMint` |
| `sources/kaibutsu_paid_features.move` | `kaibutsu_paid_features` | `0xff780a232705c6137cb00421ad07a604651d1d49fc0ea7dc2c2c271f65877a5b` | `PaidFeaturesMint` |
| `sources/dp_fe_marketplace.move` | `dp_fe_marketplace` | `0xfb494d5588b67f074e52c4edbd68cf608e6439768675072ba7950058c5941634` | `DPFEMarketplace` |

All 10 named addresses live in the single `aigarden/Move.toml` package manifest.

## Protocol addresses

See the table above. Mainnet only (the frontend also contains unrelated Solana
constants and uses Dexlyn's `supra_names_router` for `.supra` name resolution).

## Docs and code

- https://aigarden.art · https://docs.aigarden.art (litepaper)
- Frontend bundle: https://aigarden.art/assets/index-n-p24l3S.js
- No public Move source repository or GitHub org was found; interfaces are
  ABI-extracted.
- Collection/marketplace API is proxied through `https://aigarden.art/api/...`
  (e.g. `/api/supra/view` for read-only Supra views); those endpoints are
  off-chain infrastructure, not separate Move packages.

## Extraction notes

- `KaibutsuMint`, `MamoruMint` and `YomikaiRelicsMint` share the same 28-struct /
  58-function mint + bid/listing ABI; `TinyLegendsMint` adds free-mint and
  listing helpers; `DreamProtocolMint`, `FracturedEchoMint` and `PostcardsMint`
  are reservation/mint modules; `DPFEMarketplace` exposes
  `market_list`, `market_buy`, `market_cancel`, `quote_purchase` and listing
  views.
- `PaidFeaturesMint` has two separate deployments: `0x4dda…7f29` for Tiny
  Legends (`pay_for_feature`) and `0xff78…a5b` for Kaibutsu Chronicles / Mamoru
  (`pay_for_battle`, `pay_for_sidequest`), matching the frontend
  `PAID_FEATURES_CONTRACTS` table.
- `0x1::` framework types are rewritten to `supra_framework::`; `0x4::`
  token-object types are kept as raw on-chain addresses.
- Frontend also references non-package collection/object addresses
  (`0x0625…187f`, `0xcf76…d070`, `0x577a…e7c7`, `0xdb2a…558df`) and Solana
  addresses; those have no Move modules on Supra and are not included.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.aigarden'
```

Expected: 10 addresses, each `onchain_count: 1`, `local_count: 1`,
`missing: []`, `extra: []`.
