# Dexlyn interfaces

Move interface inventory for Dexlyn (DEX, CLMM, Perps, Tokenomics, SupraNS,
Bridge, and related products) on Supra mainnet and testnet, verified against the Supra RPC
(mainnet 2026-12-16, testnet 2026-12-23).

## Mainnet package addresses

| Product | Move.toml package / label | Mainnet address | Modules (coverage) | Local path |
|---|---|---|---|---|
| CLMM + IntegerMate | `DexlynClmm`, `IntegerMate` (`dexlyn_clmm`, `integer_mate`) | `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502` | 29/29 (`29` on-chain, `29` local) | `clmm/DexlynClmm/mainnet/`, `clmm/IntegerMate/mainnet/` |
| Swap (v1 AMM) | `dexlyn_swap` | `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8` | 12/12 | `swap/mainnet/` |
| Swap LP coin | `dexlyn_swap_lp` | `0x22a28a1b5264935d4778d542b1e84bca8879cf78f6183e1a9429b56a40a1a7c4` | 1/1 | `swap/mainnet/dexlyn_swap_lp/` |
| Perpetuals | `dexlyn` | `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b` | 24/24 non-test; on-chain `test_trading` is also declared locally but filtered by the checker's test-name heuristic (25 files) | `perps/mainnet/` |
| Aggregator / Universal Router | `dexlyn_aggregator` | `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7` | 6/6 | `products/aggregator/mainnet/` |
| Tokenomics / veDXLYN / gauges | `dexlyn_tokenomics` | `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4` | 17/17 | `products/tokenomics/mainnet/` |
| SupraNS core (v2.1 domains/config) | `supra_names` | `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1` | 5/5 non-test; `v2_1_test_utils` is also declared locally but filtered by the checker (6 files) | `products/supra_names/mainnet/` |
| SupraNS router | `supra_names_router` | `0x41aa7e05da1d6f014a59247d06c1832fc4437964b8d21e1f8df7a464f06ea920` | 1/1 (`router`) | `products/supra_names_router/mainnet/` |
| LP staking | `lp_staking` | `0xf4cf86556f77895cb364845b8d439b32c1ae2dda87ada2ab64553949f232246f` | 1/1 | `products/lp_staking/mainnet/` |
| veDXLYN voting | `vedxlyn_voting` | `0xa3c60b7998220c4de4dc0871cf9935efdb5b4748ff38a3ae055018f26791df68` | 1/1 | `products/vedxlyn_voting/mainnet/` |
| Bridge core (Hyperlane fork) | `dexlyn_bridge_core` | `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c` | 12/12 | `bridge/mainnet/` |
| Bridge synthetic token (`hyper_coin`, `DexlynUSDC`) | `dexlyn_bridge` | `0x8f7d16ade319b0fce368ca6cdb98589c4527ce7f5b51e544a9e68e719934458b` | 1/1 | `bridge/mainnet/` |

Manifest entries are in `scripts/protocol_addresses.json` under protocol `dexlyn`.
`dexlyn/swap/mainnet/Move.toml` uses the canonical 64-hex Swap address
(`0x0dc6…`, previously stored without the leading zero).

## Testnet package addresses

Every product folder keeps a `mainnet/` and a `testnet/` side, so switching a
dependency from one network to the other is a path change. Where a testnet
package is not public, `testnet/Move.toml` keeps `"_"` for you to fill. Verified
on `rpc-testnet.supra.com` (2026-12-23):

| Product | Testnet address | Modules | Local path |
|---|---|---|---|
| CLMM + IntegerMate + PriceFetch | `0x48516d04…30985` | 29 | `clmm/DexlynClmm/testnet/`, `clmm/IntegerMate/testnet/` |
| Swap / combined DEX (swap v1 + CLMM + IntegerMate + …) | `0x4496a672…5d54c` | 38 | `swap/testnet/` |
| Swap LP coin | `0xf4c4a507…8a46e` | 1 (`lp_coin`) | `swap/testnet/dexlyn_swap_lp/` |
| Perpetuals | `0x7d9ce413…bf03d` | 26 | `perps/testnet/` |
| Tokenomics | `0xe69f78df…b0eb7f` | 14 | `products/tokenomics/testnet/` |
| SupraNS router | `0x463e2645…ac79c` | 1 (`router`) | `products/supra_names_router/testnet/` |
| Aggregator | `_` (mainnet address `0x0e24…f5bd7` has 5/6 testnet modules) | — | `products/aggregator/testnet/` |
| SupraNS core | `_` (not found) | — | `products/supra_names/testnet/` |
| LP staking | `_` (not found) | — | `products/lp_staking/testnet/` |
| veDXLYN voting | `_` (not found) | — | `products/vedxlyn_voting/testnet/` |
| Bridge core | `_` (not found) | — | `bridge/testnet/` |

- `clmm/*/testnet` is the only 1:1 package: 27/29 modules match the mainnet ABI;
  `pool` and `clmm_router` add protocol-fee collector functions.
- `swap/testnet` re-declares modules that also exist in `clmm/*/testnet`
  (different deployments), so the same module can appear in two testnet packages.
- Testnet packages are not in the coverage manifest because
  `scripts/check_interface_coverage.py` queries the mainnet RPC only.

In `DexlynClmm/{mainnet,testnet}/Move.toml`, the `IntegerMate` dependency points
to this repo's `dexlyn/clmm/IntegerMate/{mainnet,testnet}` (`git` + `subdir`), so
the named address matches the package. The upstream
`Spikeyfun/Dexlyn_CLMM_Dex` binds `integer_mate` to mainnet and breaks a testnet
build that imports it.

## SupraNS and Dexlyn

SupraNS (`https://suprans.id`, `.supra` names) is part of the Dexlyn product
suite: the Dexlyn docs introduce Dexlyn as Perpetuals + Concentrated Liquidity
DEX + Supra Naming Service, the app/perps navigation links to SupraNS, and the
`DexlynLabs/dexlyn_products_interface` repo contains `dexlyn_sns/core`. On
mainnet, SupraNS runs as two packages: `supra_names` (`0x944f…c2f1`, 6 modules
including test utils) with the `v2_1_*` domain/config helpers, and
`supra_names_router` (`0x41aa…a920`) with the user-facing `router` module.
The address in the products repo (`0x5b3edb…ac48` / router signer
`0x87d7f7…e8d`) has no mainnet modules; the mainnet addresses above are the
ones used by `suprans.id` and confirmed via RPC/view calls. The repo's
`v2_1_domains.move` is slightly newer than mainnet (it includes protocol-fee
functions and `ProtocolFees` not present at `0x944f…c2f1`), so mainnet
interfaces were re-extracted from the on-chain ABI.

## Sources, licenses, and extraction notes

Upstream repositories inspected (cloned on 2026-12-16):

- `https://github.com/DexlynLabs/CLMM_Dex` — `master` @ `4b2d013` (2026-03-05), no license file. Existing `clmm/DexlynClmm/` and `clmm/IntegerMate/` sources are upstream copies; the 9 missing mainnet modules were added from the mainnet ABI (`abort 0` signatures/structs): `calculator`, `fetch_clmm_price`, `fetcher`, `iasset_reward`, `iasset_reward_distribution`, `liquidity`, `rewarder`, `swap_router`, `swap_scripts`. Missing mainnet declarations were also appended to existing `clmm_router.move`, `pool.move`, and `position_nft.move`; existing upstream helper functions not present in the mainnet ABI (for example `clmm_router::update_pool_uri`, `pool::reset_init_price_v2`, `pool::update_pool_uri`) are kept as older/other-version source. Note `CLMM_Dex` `Move.toml` addresses (`0x9f1f…`, PriceFetch `0x3428…`) do not match mainnet; the interface package binds to the verified `0xc3a6…` address. The repo's `PriceFetch` package defines `dexlyn_price_fetcher::fetch_clmm_price`, but on mainnet `fetch_clmm_price` lives at the CLMM package address and is declared as `dexlyn_clmm::fetch_clmm_price`.
- `https://github.com/DexlynLabs/dexlyn_swap_interface` — `main` @ `ccb8383` (2026-02-05), no license file. Existing `swap/` sources are upstream interface copies; the 9 missing mainnet modules were added from mainnet ABI (`coin_helper`, `dao_storage`, `emergency`, `liquidity_pool`, `lp_account`, `math`, `scripts`, `stable_curve`, `uq64x64`). Missing mainnet declarations (8 functions + 6 structs) were appended to `swap/sources/global_config.move`. The repo's newer `dex_v1` interface files in `dexlyn_products_interface` are partial (for example one function for `liquidity_pool`), so the mainnet ABI was authoritative.
- `https://github.com/DexlynLabs/dexlyn_perp_contracts` — `main` @ `339a061` (2025-09-25), no license file. Upstream `Move.toml` uses placeholder `dexlyn = "_"` and QA address `0x3191…8044` (0 mainnet modules); mainnet address `0x215f…2ba18b` was found in the `perps.dexlyn.com` frontend bundle and verified via RPC pagination (25 on-chain modules). Upstream source is older than mainnet and has extra/renamed test helpers and unpublished `supra_oracle` package modules, so `perps/` contains mainnet ABI interfaces for all 25 on-chain modules; upstream-only modules are not copied. Mainnet modules include `scripts`, `wrapped_coin`, `fa_coin_wrapper`, and the 5 `managed_*`/`switchboard_scripts` modules on the second RPC page.
- `https://github.com/DexlynLabs/dexlyn_products_interface` — `main` @ `c58a683` (2026-07-21), no license file. Contains interface packages for perps, tokenomics, SNS, UniversalRouter, swap v1/v2, and fee collector. Its configured mainnet candidates (`0xda93…299d` UniversalRouter, `0xf91f…88bc` tokenomics testnet, `0x58900e…e355` fee collector) have 0 mainnet modules; product mainnet addresses were located from `app.dexlyn.com`, `perps.dexlyn.com`, `suprans.id`, and `vote.dexlyn.com` frontends and verified on RPC. Upstream interface files are stale or partial (e.g. `dxlyn_coin` has 9 functions vs 22 on mainnet; `dexlyn_agg_swap` has 1 vs 5; `utils` has 4 vs 5) and `voter_wrapper`/`managed_fee_distributor` are not deployed at the mainnet addresses, so `products/` uses mainnet ABI interfaces with upstream repo attribution. The fee collector address in the repo (`0x58900e…e355`) is not on mainnet and is not in the manifest.
- `https://github.com/DexlynLabs/bridge-repo` — `main` @ `6a772c1` (2025-01-21), Apache-2.0 (`LICENSE.md` included at `dexlyn/bridge/mainnet/LICENSE.md`). This is a Hyperlane v3 Move extension fork (packages `examples`, `igps`, `isms`, `library`, `mailbox`, `router`, `synthetic-tokens`, `tokens`, `validator-announce`) audited by CDSecurity in Dec 2024 (the audit report scopes the same Move folders). Upstream `Move.toml` files use placeholder `"_"` addresses and `AptosFramework`/`aptos_framework` imports. Mainnet deployment was located through `hyper_coin` type references and the bridge frontend: core/router/mailbox/igps/ism/library modules at `0x3bedc37a…8344c` (12 modules) and `DexlynUSDC` `hyper_coin` at `0x8f7d16ad…3458b`. `dexlyn/bridge/mainnet/` contains ABI-extracted interfaces (`abort 0`, using `supra_framework::`) for those 13 mainnet modules; full audited source was not copied because it is unaddressed and uses `aptos_framework` imports. The frontend also lists `0xb4d57353…e12e::hyper_coin::DexlynUSDT` on mainnet, but that address currently has 0 modules on mainnet and is not in the manifest. Testnet addresses (`0x5962…`, `0x40688…`, `0xf4c4…`) are not mainnet.
- `https://github.com/DexlynLabs/dexlyn_econia` — `main` @ `e432196` (2025-08-12), no license file. Configured address `0x7b00569d…b450` has 0 modules on mainnet; not added to the manifest.

Contract addresses referenced from the Dexlyn docs (`https://docs.dexlyn.com/dev-docs/integration`)
confirm the Swap address `0x0dc6…70d8`; docs pages for CLMM/Perpetuals/Tokenomics
do not publish additional package addresses.

## Coverage and verification

The coverage checker reads `scripts/protocol_addresses.json`, scans all local
`Move.toml` + `sources/**/*.move` below `dexlyn/`, and paginates
`/rpc/v1/accounts/{address}/modules` for each address:

```
$ python3 scripts/check_interface_coverage.py --json | jq '[.dexlyn[] | {label, onchain_count, local_count, missing, extra}]'
[
  {"label":"clmm","onchain_count":29,"local_count":29,"missing":[],"extra":[]},
  {"label":"swap","onchain_count":12,"local_count":12,"missing":[],"extra":[]},
  {"label":"swap_lp","onchain_count":1,"local_count":1,"missing":[],"extra":[]},
  {"label":"perps","onchain_count":24,"local_count":24,"missing":[],"extra":[]},
  {"label":"aggregator","onchain_count":6,"local_count":6,"missing":[],"extra":[]},
  {"label":"tokenomics","onchain_count":17,"local_count":17,"missing":[],"extra":[]},
  {"label":"supra_names","onchain_count":5,"local_count":5,"missing":[],"extra":[]},
  {"label":"supra_names_router","onchain_count":1,"local_count":1,"missing":[],"extra":[]},
  {"label":"lp_staking","onchain_count":1,"local_count":1,"missing":[],"extra":[]},
  {"label":"vedxlyn_voting","onchain_count":1,"local_count":1,"missing":[],"extra":[]},
  {"label":"bridge_core","onchain_count":12,"local_count":12,"missing":[],"extra":[]},
  {"label":"bridge_hyper_coin","onchain_count":1,"local_count":1,"missing":[],"extra":[]}
]

$ python3 scripts/test_check_interface_coverage.py
Ran 6 tests in 0.002s — OK
```

ABI parity was checked for all 88 generated interface files against the v2
`/rpc/v2/accounts/{address}/modules/{module}` ABI: module names, struct
names/abilities, function names/visibility/entry/view flags and brace balance
all match, and generated new files contain no `aptos_framework::` references.
Existing CLMM/Swap upstream modules were also checked for missing mainnet
declarations; missing functions/structs were appended with `abort 0` stubs and
preserved CRLF line endings.

## Notes / open items

- No local module is extra against the known Dexlyn mainnet addresses; earlier
  notes about `clmm_router`, `position_nft`, `full_math_u64`, `full_math_u128`
  being absent from mainnet were stale — all four exist on chain. Existing
  sources are kept as supplied; extra upstream helper functions not on the
  mainnet ABI remain documented as older/other-version code, not deleted.
- Dexlyn Launchpad/IDO (`https://docs.dexlyn.com/ido`) had no DexlynLabs Move
  repo or verified mainnet package found in this pass; not added.
- Contracts listed by frontends but with 0 mainnet modules were not added:
  `0xb4d57353…e12e` (DexlynUSDT), `0x58900e29…e355` (fee collector), product
  testnet/QA addresses above, and `0x7b00569d…b450` (econia).
