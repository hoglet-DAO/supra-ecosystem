# Supra Ecosystem — Protocol & Interface Tracker

Working inventory of Supra L1 core services and ecosystem dApps: what is already
extracted in this repo, where to read the docs, and what is still missing.

**Last checked:** 2026-12-16

## Status legend

| Status | Meaning |
|---|---|
| `present` | Move sources / interfaces are already in this repo |
| `partial` | Some modules are present, but other product modules are still missing |
| `missing` | Not in this repo yet |
| `docs/API only` / `API / off-chain only` | Off-chain app or API; no public Move contracts to extract |
| `EVM only` | Contracts live on SupraEVM, not on the Supra L1 Move runtime |
| `dead/inactive` | Product shut down or domain expired; nothing to extract |
| `inactive / no public interface` | Protocol exists but publishes no interface |
| `no public contracts found` | No verified on-chain package located |

---

## Repo map

| Folder | Protocol | What is inside |
|---|---|---|
| `aigarden/` | AI Garden | 10 mainnet collection mint, paid-feature and marketplace modules (ABI-extracted interfaces) |
| `atmos/` | Atmos Protocol | Aggregator, AMM liquidity pool, launchpad |
| `crystara/` | Crystara | 11 mainnet blind-box, marketplace (Token v1 / v2), airdrop, LST and game modules (ABI-extracted interfaces) |
| `deri/` | Deri V4 (Supra Move) | 10 mainnet gateway, vault, token, math and state modules (ABI-extracted interfaces) |
| `dexlyn/` | Dexlyn | Swap, LP coin, CLMM + IntegerMate math, Perpetuals, Products (aggregator, tokenomics, SupraNS, LP staking, veDXLYN voting), Bridge (Hyperlane core + DexlynUSDC) |
| `evm/toonswap/` | ToonSwap (SupraEVM) | Solidity addresses, source notes and compiled ABIs (`abis/`); outside Move manifest/checker |
| `evm/supranova/` | SupraNova / HyperNova bridge (EVM side) | Historical upstream Solidity interfaces (`interfaces/upstream/`), documented current ABI (`CURRENT_ABI.md`) and mainnet proxy/implementation addresses (`addresses.json`); outside Move manifest/checker |
| `hoglet/` | Hoglet (formerly Spikey) | AMM, router, oracle, staking, launcher, NFT wrapper, vault, DAO suite |
| `hellotrade/` | HelloTrade (HELLO DEX) | Concentrated-liquidity DEX, launchpad/launcher, staking/locker, sniper, premarket (24 mainnet modules, ABI-extracted interfaces) |
| `hypemarket/` | HypeMarket | Prediction market core + helper packages (all 13 mainnet modules, ABI-extracted interfaces) |
| `leoex/` | LeoEx | DEX / OTC / IDO / repo / bond / market package (all 9 mainnet modules, ABI-extracted interfaces) |
| `solido/` | Solido Money | Flow liquid staking (`vault/`), Cash CDP + Grow vault (`cdp/`), SOLID genesis airdrop (`airdrop/`), deprecated local wrapper (`flow/`) |
| `supra/` | Supra core services | DORA oracle (multi-chain), dVRF (multi-chain), PoEL / iAssets / DFMM, SupraNova bridge, Citadel vaults, Supra Automation |
| `supralend/` | Supralend | Lending / money market core package (7 mainnet modules, ABI-extracted interfaces) |
| `supwars/` | supWARs | Escrow / Play, Floor, WARs DEX / raise (all 31 mainnet modules) |

---

## 1. Supra core protocol interfaces

| Protocol / product | Local path | Mainnet address(es) / modules | Docs | Status |
|---|---|---|---|---|
| Supra Oracles (DORA price feeds, pull + push) | `supra/dora/` — Supra L1, Aptos, Sui, Movement M1/M2 | Supra L1 `supra_oracle = 0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150` (15 mainnet modules; 15 local) | https://docs.supra.com/oracles/overview · https://docs.supra.com/oracles/data-feeds/push-oracle | `present` (Supra L1 15/15 verified 2026-12-16) |
| Supra dVRF (verifiable randomness) | `supra/dvrf/` — Supra L1 + Aptos, mainnet/testnet | Supra L1 `supra_addr = 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae` (5 mainnet modules; 5 local) | https://docs.supra.com/dvrf/overview | `present` (Supra L1 5/5 verified 2026-12-16) |
| PoEL / iAssets / DFMM (Proof of Efficient Liquidity) | `supra/POEL/` — mainnet + testnet; mainnet modules include `sources/supranova/` (bridge), `sources/citadel/` (`citadel_vault`), `sources/common/`, `sources/governance/`, and sibling packages `supra/{hypernova,access_control,oracle}/{mainnet,testnet}` | Mainnet `dfmm_framework = 0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932` (26 modules incl. POEL, SupraNova bridge, Citadel; 26 local) | https://docs.supra.com/proof-of-efficient-liquidity-poel/overview · https://github.com/Entropy-Foundation/IntraLayer | `present` (26/26 verified; `evm_hypernova_adapter` confirmed on mainnet) |
| Supra Automation / AutoFi | `supra/automation/` | `0x1::automation_registry` mainnet (53 exposed functions, 48 structs; reference-only mirror of upstream SupraFramework source) — recorded in manifest `excluded_addresses`, excluded from strict coverage because `0x1` hosts unrelated framework modules | https://docs.supra.com/automation · https://autofi.supra.com | `present` (reference-only upstream mirror, Apache-2.0) |
| SupraNova Bridge (cross-chain messaging & token bridge) | `supra/POEL/mainnet/sources/supranova/` + `supra/hypernova/mainnet/` (`hypernova_core`, shared `dfmm_framework` `0xda20…f932` package) | Bridge modules (`hypernova_core`, `hypernova_core_from_supra`, `eth_types`, `helpers`, `message_types`, `proof_verifier`, `fee_operator`, `token_bridge_codec`, `token_bridge_service`, `token_vault`, `wrapped_token_deployer`) locally covered | https://docs.supra.com/supranova · EVM side: `evm/supranova/` | `present` (bridge modules locally covered; `hypernova_core` resolved from git; EVM upstream interfaces are historical and the deployed ABI is not public) |
| SupraEVM / cross-VM transfers | — | Solidity/EVM side; predeployed & system contracts | https://docs.supra.com/network/evm · https://docs.supra.com/network/cross-vm-transfers | `docs/API only` |
| Supra AI Agents | — | Not an interface package | https://docs.supra.com/ai-agents | `docs/API only` |
| Supra Containers / microchains | — | Infrastructure; no public Move interface tracked yet | https://supra.com/vertical-integration/ | `docs/API only` |
| Native Supra Staking | — | Staking interface not pulled | https://supra.com/data/validators | `missing` |
| Supra Framework, CLI & SDKs (baseline for all Move packages) | Dependency `SupraFramework` (Entropy-Foundation/aptos-core, rev `dev`) in each `Move.toml` | — | https://docs.supra.com/network/move · https://github.com/Entropy-Foundation/supra-ts-sdk | `present` (as dependency) |

---

## 2. Ecosystem dApps with interfaces in this repo

| Protocol | Local path & coverage | Mainnet package / module addresses | Docs & code | Status |
|---|---|---|---|---|
| **Atmos Protocol** | `atmos/aggregator/mainnet/` (smart router: 5 modules), `atmos/liquidity_pool_and_launchpad/mainnet/` (`atmos_entry_coin`, `atmos_entry`, `atmos_pump`, `liquidity_pool` + 12 swap/launchpad modules), `atmos/{aggregator,liquidity_pool_and_launchpad,common}/testnet/`; see `atmos/README.md` | Aggregator `atmos_aggregator = 0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8` (5/5 mainnet modules)<br>Swap/launchpad `atmos_swap = 0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234` (16/16 mainnet modules) | https://knowledge.atmos.ag/ · https://atmos.ag · https://github.com/AtmosExchange · https://github.com/AtmosExchange/atmos_swap_interface | `present` (5/5 + 16/16 verified 2026-12-16; upstream stale for existing modules, gaps filled from mainnet ABI) |
| **Dexlyn** | `dexlyn/swap/mainnet/` (router, curves, LP coin), `dexlyn/clmm/DexlynClmm/mainnet/` + `IntegerMate/` (CLMM, positions, fee tiers, partner), `dexlyn/perps/mainnet/`, `dexlyn/products/{aggregator,tokenomics,supra_names,supra_names_router,lp_staking,vedxlyn_voting}/{mainnet,testnet}/`, `dexlyn/bridge/mainnet/`; see `dexlyn/README.md` | CLMM `dexlyn_clmm = 0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502` (29/29)<br>Swap `dexlyn_swap = 0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8` (12/12)<br>LP `dexlyn_swap_lp = 0x22a28a1b5264935d4778d542b1e84bca8879cf78f6183e1a9429b56a40a1a7c4` (1/1)<br>Perps `dexlyn = 0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b` (24/24 non-test; `test_trading` filtered)<br>Aggregator `dexlyn_aggregator = 0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7` (6/6)<br>Tokenomics `dexlyn_tokenomics = 0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4` (17/17)<br>SupraNS `supra_names = 0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1` (5/5 non-test; `v2_1_test_utils` filtered) + router `supra_names_router = 0x41aa7e05da1d6f014a59247d06c1832fc4437964b8d21e1f8df7a464f06ea920` (1/1)<br>LP staking `0xf4cf86556f77895cb364845b8d439b32c1ae2dda87ada2ab64553949f232246f` (1/1)<br>veDXLYN voting `0xa3c60b7998220c4de4dc0871cf9935efdb5b4748ff38a3ae055018f26791df68` (1/1)<br>Bridge core `dexlyn_bridge_core = 0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c` (12/12) + `DexlynUSDC` `hyper_coin` `dexlyn_bridge = 0x8f7d16ade319b0fce368ca6cdb98589c4527ce7f5b51e544a9e68e719934458b` (1/1) | https://docs.dexlyn.com/ · https://dexlyn.com · https://suprans.id · https://github.com/DexlynLabs/CLMM_Dex · https://github.com/DexlynLabs/dexlyn_swap_interface · https://github.com/DexlynLabs/dexlyn_perp_contracts · https://github.com/DexlynLabs/dexlyn_products_interface · https://github.com/DexlynLabs/bridge-repo | `present` (all 12 verified Dexlyn mainnet addresses 0 missing/extra 2026-12-16; SupraNS covered under Dexlyn products; launchpad/IDO has no verified mainnet package yet; testnet packages under `dexlyn/<product>/testnet/`, not in manifest) |
| **Hoglet** (formerly Spikey) | `hoglet/amm/` (+ `deps/razor_libs/`), `hoglet/launcher/`, `hoglet/stake_fa/`, `hoglet/nft_wrapper/{active,legacy}/`, `hoglet/vault/`, `hoglet/buffer/`, `hoglet/games/{vrf_manager,no_loss_lottery,raffle,wheel}/`, `hoglet/dao/*` (boost, factory, genesis, libs, router, scripts, tax router, tokens, views), `hoglet/intents/{base,core,xchain}/{mainnet,testnet}/` (Hoglet Intents V4: base 7 modules at assigned `0x8770…0d2f` not yet deployed, core 11, xchain 9; core/xchain fresh addresses pending `_`, old V3 testnet `0xc555…`/`0x74c1…`/`0xe6a9…` excluded); see `hoglet/README.md` | AMM/staking `spike_amm = 0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083` (41 mainnet modules; 41 local + legacy `amm_zap`)<br>Vault `0x06dc465fc9c70df95df1e1c0b1fb44d72d70a2f0479dd8ee8158e79e8a6f171a` (3/3)<br>DAO/launcher packages: 0 missing (full audit below)<br>NFT Wrapper active `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b` (1/1; legacy `0x29266888…8d56` kept under `legacy/`)<br>Buffer `0xe085a5838d7b7bf7c49b0eb9f32bf9f372bd39ceb8ce4e19d20fc1a81b675e24` (1/1, `manager`)<br>Games: `0x9b7f4fa1…da246` (1/1), `0xcc92c44b…13fc0` (3/3: `flash_loan`, `lottery_ticket`, `no_loss_lottery`), `0x6cd510b1…be7c3` (1/1), `0xc5892e55…27dcd` (1/1) | https://docs.hoglet.xyz/docs · https://docs.hoglet.xyz/en/docs/developers/contracts · https://hoglet.xyz · https://github.com/hoglet-DAO/amm_contracts · https://github.com/hoglet-DAO/DAO_contracts · https://github.com/hoglet-DAO/hoglet-sdk | `present` (all active Hoglet addresses 0 missing verified 2026-12-16; local `amm_zap` documented as legacy/unpublished) |
| **Solido Money** | `solido/vault/` (Flow `vault::*`: `vault_core`, `strategy_core`, `strategy_delegation`, `strategy_staking`, `strategy_validator`), `solido/cdp/` (Cash CDP + Grow `vault_core`: `config`, `events`, `cdp_multi`, `positions`, `fa_adapter`, `vault_core`, `price_oracle`, `strategy_core`, `enhanced_price_oracle`), `solido/airdrop/` (SOLID genesis `airdrop`), `solido/flow/` (deprecated unpublished local wrapper); see `solido/README.md` | Flow package/deployer `vault = 0x81846514536430ea934c7270f86cf5b067e2a2faef0e91379b4f284e91c7f53c` (5/5 mainnet modules; `$stSUPRA` = `vault_core::VaultShare`)<br>Cash/Grow deployer `SOLIDO = 0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637` (9/9 mainnet modules; `$CASH` = `cdp_multi::CASH`, Grow `$bCASH` = `vault_core::VaultShare`)<br>SOLID genesis airdrop `PROTO = 0xdccd527fafcdb956a27b78b7b26bd754698f1363a18ccfe42339ed744eb6faf4` (1/1: `airdrop`) | https://solido-money.gitbook.io/solido · https://solido-money.gitbook.io/solido/information/contracts · https://solido-money.gitbook.io/solido/information/audit-reports · https://solido.money · https://github.com/Solido-Money | `present` (5/5 + 9/9 + 1/1 verified; 0 missing; local `cash_flow::flow` at `0x9176…3637` is unpublished legacy, kept; upstream `safv-core`/`veSOLID`/vesting addresses have 0 mainnet modules; Lend not published) |
| **supWARs** | `supwars/escrow/` (6 modules), `supwars/floor/` (2), `supwars/dex/` (23) — closed-source ABI interfaces | Escrow/Play `escrow = 0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b` (6/6)<br>Floor `floor = 0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61` (2/2)<br>WARs DEX/raise `dex = 0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48` (23/23)<br>House token (FA) `0xb50c07698cec3f5d967ab9b295321ae02401b5d9d23b468810b0ac1f89dc3602`; operator `0x817356da79f3cd562efbb4460d170dde26b75699e927ed4a0ee720441b42daae`; treasury `0x50987fc421cea6441a68ba97f04bea9b892e02364e6c461fee7f750feb6ed540` | https://supwars.fun · https://play.supwars.fun/docs · https://floor.supwars.fun/docs/developers | `present` (31/31 verified 2026-12-16) |
| **HelloTrade** | `hellotrade/mainnet/` (24 modules: `assets`, `clmm_math`, `fair_launch`, `fee_engine`, `full_math`, `grad_pool`, `i128`, `i32`, `launch_pool`, `launcher`, `locker`, `lp_farm`, `oracle`, `pool`, `premarket`, `referral`, `router`, `sniper`, `staking`, `studio`, `tax`, `tick_math`, `vault`, `vesting`) — ABI interfaces; testnet folder with `_` placeholder | Mainnet package `hellotrade = 0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64` (24/24) | https://docs.hello.trade/ · https://github.com/DefiLlama/DefiLlama-Adapters/tree/main/projects/hello-dex · https://defillama.com/protocol/hello-dex | `present` (24/24 verified 2026-12-26; ABI-extracted, no public Move source found; testnet pending) |
| **Supralend** | `supralend/` (7 modules: `res`, `pool`, `config`, `points`, `rewards`, `log_exp_math`, `fixed_point64`) — closed-source ABI interfaces | Core `supralend = 0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439` (7/7)<br>Testnet Core `0x048d8e86f3610ca2ad4d79011ae1ddc848923156a06972a769f2e990ceb7e989` | https://supralend.gitbook.io/supralend · https://supralend.gitbook.io/supralend/products/money-market/contract-addresses | `present` (7/7 verified 2026-12-16; ABI-extracted, no published Move source found) |
| **HypeMarket** | `hypemarket/core/` (11 modules), `hypemarket/helper/` (2 modules) — closed-source ABI interfaces | Core `hypemarket_core = 0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8` (11/11: `market`, `acl_manage`, `fee_handler`, `error_config`, `market_events`, `outcome_token`, `lslmsr_dynamic`, `market_factory`, `outcome_factory`, `alpha_curve_config`, `market_config_manager`)<br>Helper `hypemarket_helper = 0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151` (2/2: `boost_vault`, `market_helper`) | https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs · https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs/developers/bot-trading-guide · https://github.com/HypeMarket-Protocol · https://beta.hypemarket.trade | `present` (13/13 verified 2026-12-16; ABI-extracted, bot guide signatures cross-checked) |
| **LeoEx** | `leoex/` (9 modules: `LEO`, `ido`, `otc`, `core`, `repo`, `leoex`, `PRELEO`, `leobond`, `leomarket`) — closed-source ABI interfaces | Mainnet package `leoex = 0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12` (9/9) | No official docs/repo found · third-party: https://supratools.app/move-dex/leoex/ · https://suprascan.io/address/0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12 | `present` (9/9 verified 2026-12-16; ABI-extracted, no published Move source found) |
| **AI Garden** | `aigarden/` (10 packages, 1 module each: `KaibutsuMint`, `MamoruMint`, `TinyLegendsMint`, `YomikaiRelicsMint`, `DreamProtocolMint`, `FracturedEchoMint`, `PostcardsMint`, `PaidFeaturesMint` x2, `DPFEMarketplace`) — closed-source ABI interfaces | `KaibutsuMint` `0xc926abc1…8ae0f1`<br>`MamoruMint` `0x305f1e2e…e1ad28`<br>`TinyLegendsMint` `0xc13ec4f7…fdd105de`<br>`YomikaiRelicsMint` `0x185748fc…fd4d65503`<br>`DreamProtocolMint` `0x6d30bcc0…8d3b5b7`<br>`FracturedEchoMint` `0xc0c0ea9b…848ce13b`<br>`PostcardsMint` `0x43b5b27e…c077b4f55`<br>`PaidFeaturesMint` `0x4dda7f4c…24be7f29` (Tiny Legends) + `0xff780a23…65877a5b` (Kaibutsu/Mamoru)<br>`DPFEMarketplace` `0xfb494d55…c5941634` (10/10) | https://aigarden.art · https://docs.aigarden.art · frontend bundle `https://aigarden.art/assets/index-n-p24l3S.js` | `present` (10/10 verified 2026-12-16; ABI-extracted, no public Move repo found) |
| **Crystara** | `crystara/` (11 modules: `gamev1`, `airdrop`, `utilsv1`, `burner_v1`, `formatsv1`, `object_query`, `lst_collection_v1`, `crystara_blindbox_v1`, `token0x3_marketplace_v1`, `token0x4_marketplace_v1`, `crystara_admin_blindbox_v1`) — ABI interfaces | Mainnet package `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85` (11/11) | https://crystara.trade · https://docs.crystara.trade/ · https://github.com/Crystara-Markets | `present` (11/11 verified 2026-12-16; partial upstream repos, mainnet modules ABI-extracted) |
| **Deri V4 (Supra)** | `deri/` (10 modules: `iou`, `i256`, `vault`, `ltoken`, `ptoken`, `gateway`, `coin_wrapper`, `global_state`, `reward_store`, `safe_math256`) — ABI interfaces | Mainnet package `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87` (10/10); vault objects `0x9eea5363…6c894`, `0x4e49f1c8…42938d` | https://deri.io · https://docs.deri.io/library/list-of-smart-contracts · https://github.com/deri-protocol/deriprotocol-v4-supra | `present` (10/10 verified 2026-12-16; Supra deployment is Move, other chains EVM) |

---

## Verified mainnet audit (2026-12-16)

Reproduce with `python3 scripts/check_interface_coverage.py` (or `--json`). The
checker reads `scripts/protocol_addresses.json`, resolves local
`module <named>::<name>` declarations using each package's `Move.toml` named
addresses, filters test modules, and fetches every page of
`GET /rpc/v1/accounts/{address}/modules` (passing `?start=<cursor>` until the
page is empty). `missing` = on-chain modules not declared locally; `extra` =
local modules not present on chain (do not delete; document as legacy/deprecated).

### Existing folders — per-address coverage

| Folder / protocol | Address (label) | On-chain | Local | Missing | Extra |
|---|---|---:|---:|---|---|
| `supra/dora` | `dora` `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150` | 15 | 15 | — | — |
| `supra/dvrf` | `dvrf` `0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae` | 5 | 5 | — | — |
| `supra/POEL` | `poel` `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932` | 26 | 26 | — | — |
| `atmos` | `aggregator` `0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8` | 5 | 5 | — | — |
| `atmos` | `swap_launchpad` `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234` | 16 | 16 | — | — |
| `dexlyn` | `clmm` `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502` | 29 | 29 | — | — |
| `dexlyn` | `swap` `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8` | 12 | 12 | — | — |
| `dexlyn` | `swap_lp` `0x22a28a1b5264935d4778d542b1e84bca8879cf78f6183e1a9429b56a40a1a7c4` | 1 | 1 | — | — |
| `dexlyn` | `perps` `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b` (`test_trading` filtered) | 24 | 24 | — | — |
| `dexlyn` | `aggregator` `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7` | 6 | 6 | — | — |
| `dexlyn` | `tokenomics` `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4` | 17 | 17 | — | — |
| `dexlyn` | `supra_names` `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1` (`v2_1_test_utils` filtered) | 5 | 5 | — | — |
| `dexlyn` | `supra_names_router` `0x41aa7e05da1d6f014a59247d06c1832fc4437964b8d21e1f8df7a464f06ea920` | 1 | 1 | — | — |
| `dexlyn` | `lp_staking` `0xf4cf86556f77895cb364845b8d439b32c1ae2dda87ada2ab64553949f232246f` | 1 | 1 | — | — |
| `dexlyn` | `vedxlyn_voting` `0xa3c60b7998220c4de4dc0871cf9935efdb5b4748ff38a3ae055018f26791df68` | 1 | 1 | — | — |
| `dexlyn` | `bridge_core` `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c` | 12 | 12 | — | — |
| `dexlyn` | `bridge_hyper_coin` `0x8f7d16ade319b0fce368ca6cdb98589c4527ce7f5b51e544a9e68e719934458b` | 1 | 1 | — | — |
| `hoglet` | `amm_staking` `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083` | 41 | 41 | — | `amm_zap` |
| `hoglet` | `vault` `0x06dc465fc9c70df95df1e1c0b1fb44d72d70a2f0479dd8ee8158e79e8a6f171a` | 3 | 3 | — | — |
| `hoglet` | `dao_boost` `0x0893f46752ea8ee1416cf061c2f0ffd4ff538020630731c4e96074f3d64e0107` | 1 | 1 | — | — |
| `hoglet` | `dao_factory` `0xe7ebc7fa1e5d6ce8a102780dd22577a5f8bc9cdb9de7c9fb250176b017f25fcd` | 14 | 14 | — | — |
| `hoglet` | `dao_genesis` `0x7ea1513782150d8c19896dd9da91215d7b81d10ad4c0ae1467167b6c8834d037` | 1 | 1 | — | — |
| `hoglet` | `dao_libs` `0xc91177c0c283292d8de2a1be69926d904d055bc8ae758a2a2958e7508121a30e` | 5 | 5 | — | — |
| `hoglet` | `dao_router` `0x81d6612bb40d99e79fa99114a82953a3a19971b37b147ea269ce4a535288fbb8` | 8 | 8 | — | — |
| `hoglet` | `dao_scripts` `0x739eb15a8beb2660db940041b5c29e96270feb2ee77eecb023877f22cee977e9` | 2 | 2 | — | — |
| `hoglet` | `dao_tax_router` `0x74329c1fd2d57b2a902f737b5ad71b4610214635de74b8dbeb82be9b1a985493` | 1 | 1 | — | — |
| `hoglet` | `dao_tokens` `0x195047fcb6bb4c2918ab5c61e08a777a575bc2f32116bfc40bbed49c04a13bf8` | 1 | 1 | — | — |
| `hoglet` | `dao_views` `0xf3f3650ace9d98102b7023c61c1f6c5a698008ded9662585faf069c4810cb24e` | 3 | 3 | — | — |
| `hoglet` | `launcher_core` `0xd6a0e979c0a05fadc1e545e0a445beb4de2dd33405f985948e0ea4a2abd89885` | 7 | 7 | — | — |
| `hoglet` | `launcher_hodl` `0x88aea8365bb06baea79e29375b64b9684b033768ec45483ee23a506be66bbdd4` | 2 | 2 | — | — |
| `hoglet` | `nft_wrapper_legacy` `0x2926688850d36e736b1b80bdafaafffba51da5e8cac98d721380e70f0f568d56` | 1 | 1 | — | — |
| `hoglet` | `nft_wrapper_active` `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b` | 1 | 1 | — | — |
| `hoglet` | `buffer` `0xe085a5838d7b7bf7c49b0eb9f32bf9f372bd39ceb8ce4e19d20fc1a81b675e24` | 1 | 1 | — | — |
| `hoglet` | `games_vrf` `0x9b7f4fa1b080d2e7d58a25e42e462535f13d7d72884153726e47148dac9da246` | 1 | 1 | — | — |
| `hoglet` | `games_lottery` `0xcc92c44b2cb8b79acc6d5e7e47761b130095f20432340cc529d8ed6d10613fc0` | 3 | 3 | — | — |
| `hoglet` | `games_raffle` `0x6cd510b1f4cf2000024fad523a820aa65504ff3fefe7d9a4b0d812557ccbe7c3` | 1 | 1 | — | — |
| `hoglet` | `games_wheel` `0xc5892e55dd783a8cfba43c688d74adb459d78e1e238864b8009bade055427dcd` | 1 | 1 | — | — |
| `solido` | `flow` `0x81846514536430ea934c7270f86cf5b067e2a2faef0e91379b4f284e91c7f53c` | 5 | 5 | — | — |
| `solido` | `cash_grow` `0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637` | 9 | 10 | — | `flow` |
| `solido` | `airdrop` `0xdccd527fafcdb956a27b78b7b26bd754698f1363a18ccfe42339ed744eb6faf4` | 1 | 1 | — | — |
| `supwars/escrow` | `escrow` `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b` | 6 | 6 | — | — |
| `supwars/floor` | `floor` `0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61` | 2 | 2 | — | — |
| `supwars/dex` | `dex` `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48` | 23 | 23 | — | — |
| `supralend` | `core` `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439` | 7 | 7 | — | — |
| `hellotrade` | `package` `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64` | 24 | 24 | — | — |
| `hypemarket` | `core` `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8` | 11 | 11 | — | — |
| `hypemarket` | `helper` `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151` | 2 | 2 | — | — |
| `leoex` | `package` `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12` | 9 | 9 | — | — |
| `crystara` | `package` `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85` | 11 | 11 | — | — |
| `aigarden` | `kaibutsu_mint` `0xc926abc12a95fde7fa115d93988656b00fbc377ad1b185c76b90d1acca8ae0f1` | 1 | 1 | — | — |
| `aigarden` | `mamoru_mint` `0x305f1e2e9bb0198465af1ab9a67da7a53072ba6596efb6640fe7096847e1ad28` | 1 | 1 | — | — |
| `aigarden` | `tiny_legends_mint` `0xc13ec4f7b8e31667cb279f07234980bee143da3f3327b300d198fba3fdd105de` | 1 | 1 | — | — |
| `aigarden` | `yomikai_relics_mint` `0x185748fca8e878ad8ec221ad07519c6941261c89ed601706e308ec0fd4d65503` | 1 | 1 | — | — |
| `aigarden` | `dream_protocol_mint` `0x6d30bcc06fe94c524236f2870072df07f399253f6628057fc4dd38e8f8d3b5b7` | 1 | 1 | — | — |
| `aigarden` | `fractured_echo_mint` `0xc0c0ea9b2c001c7807c19ef41017ab1c9974ed5ec494e5e5b18cb14d848ce13b` | 1 | 1 | — | — |
| `aigarden` | `postcards_mint` `0x43b5b27e268cbf24116d96f483077a7be9e0b8b674b88c6e16efa50c077b4f55` | 1 | 1 | — | — |
| `aigarden` | `tiny_legends_paid_features` `0x4dda7f4c66c969a1a10cd515a7837ed4b46623ac1550cb493eebd24e24be7f29` | 1 | 1 | — | — |
| `aigarden` | `kaibutsu_paid_features` `0xff780a232705c6137cb00421ad07a604651d1d49fc0ea7dc2c2c271f65877a5b` | 1 | 1 | — | — |
| `aigarden` | `dp_fe_marketplace` `0xfb494d5588b67f074e52c4edbd68cf608e6439768675072ba7950058c5941634` | 1 | 1 | — | — |
| `deri` | `package` `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87` | 10 | 10 | — | — |

Audit notes:

- **Atmos completed** (task 5): `AtmosExchange/atmos_swap_interface` (`main`,
  commit `3268d7c`, 2025-11-19) only ships 5 modules and its existing
  `atmos_agg_swap`, `atmos_pump`, and `liquidity_pool` files miss functions and
  structs present on mainnet. Added 4 aggregator + 12 swap/launchpad modules and
  appended missing ABI declarations to the existing 3 modules (`atmos_pump` +8
  functions / 2 structs, `liquidity_pool` +43 functions / 16 structs,
  `atmos_agg_swap` +1 struct). Upstream repo has no license file; existing files
  kept with attribution, new modules are ABI-only (`abort 0`). Coverage verified
  with `python3 scripts/check_interface_coverage.py` (5/5 and 16/16, no missing
  or extra). Addresses and source links are in `atmos/README.md`; manifest
  addresses were already recorded in `scripts/protocol_addresses.json`.
- **Hoglet completed** (task 4): AMM/staking recovered full 41 modules by adding
  mainnet-ABI interfaces for `amm_oracle_v2`, `stake_fa_config`, and
  `amm/deps/razor_libs/` (26 math/library modules mapped to the same
  `0x3045…3083` address). Missing launcher (`asset_manager`, `launch_vault`,
  `math`, `migration`, `pool`) and DAO factory (`herald`, `jubilee`) modules were
  added as mainnet-ABI interface stubs (`abort 0`), because the upstream repos
  are restricted-license or unlicensed and are not redistributed; router
  `dao_treasury` extracted from mainnet ABI. Active NFT Wrapper `0x819e…8051b`,
  Buffer `0xe085…675e24`, and Games packages (`0x9b7f…da246`, `0xcc92…13fc0`,
  `0x6cd5…be7c3`, `0xc589…27dcd`) added under `hoglet/nft_wrapper/active/`,
  `hoglet/buffer/`, and `hoglet/games/`; legacy NFT wrapper `0x2926…8d56` kept
  under `hoglet/nft_wrapper/legacy/`. Local `amm_zap` is not on mainnet; kept
  documented as legacy/unpublished in `hoglet/README.md`. Upstream-only Buffer
  `liquidity_buffer` and Games `rps`/`zap_router_lottery` were not added because
  they are not at the verified active addresses. `HOGL`
  `0x2ff2ca7683cde2e2d4acb53c3e1c52114b4f8a80a86bac2a065a6d487436ac1d` has 0
  modules on chain (token/named address, not a package). Full active coverage
  verified with `python3 scripts/check_interface_coverage.py` (no ERR; 0 missing
  for all Hoglet active addresses).
- **Supra `0x1::automation_registry`** is excluded from strict address coverage
  because `0x1` contains unrelated framework modules; its authoritative open-source
  module ships with `SupraFramework` (`Entropy-Foundation/aptos-core` rev `dev`,
  Apache-2.0), and `supra/automation/` is a reference-only mirror of that upstream
  file (kept for browsing; address recorded under `excluded_addresses` in
  `scripts/protocol_addresses.json`).
- **POEL dependencies split by network**: `hypernova_core`, `access_control`
  and `supra_oracle` live as sibling packages in
  `supra/{hypernova,access_control,oracle}/{mainnet,testnet}/`, and both POEL
  `Move.toml` files consume them from this repo's GitHub URL
  (`hoglet-DAO/supra-ecosystem`, with `subdir` and `rev = "main"`). The manifest
  entry for `poel` searches the whole `supra/` tree, so all 26 mainnet modules
  are counted (0 missing / 0 extra). The other modules are interface-extracted
  from mainnet ABI under `sources/supranova/`, `sources/citadel/`,
  `sources/common/`, and `sources/governance/`. `evm_hypernova_adapter` is
  confirmed present on mainnet.
- **Dexlyn completed** (task 6): `clmm_router`, `position_nft`,
  `full_math_u64`, and `full_math_u128` are all present on mainnet (no extra
  local modules; earlier note was stale). Added the 9 missing CLMM modules
  (`calculator`, `fetch_clmm_price`, `fetcher`, `iasset_reward`,
  `iasset_reward_distribution`, `liquidity`, `rewarder`, `swap_router`,
  `swap_scripts`) and 9 missing Swap modules (`coin_helper`, `dao_storage`,
  `emergency`, `liquidity_pool`, `lp_account`, `math`, `scripts`,
  `stable_curve`, `uq64x64`) from mainnet ABI; appended missing mainnet
  declarations to existing `clmm_router`, `pool`, `position_nft`, and Swap
  `global_config` (existing upstream legacy helpers kept). Added
  `dexlyn/perps/mainnet/` (mainnet `0x215f…2ba18b`, 24/24 non-test + `test_trading`
  filtered), `dexlyn/products/` (`aggregator` `0x0e24…5bd7` 6/6,
  `tokenomics` `0xc7ce…77f4` 17/17, SupraNS `supra_names` `0x944f…c2f1`
  5/5 non-test + `supra_names_router` `0x41aa…a920` 1/1, `lp_staking`
  `0xf4cf…246f` 1/1, `vedxlyn_voting` `0xa3c6…df68` 1/1), and
  `dexlyn/bridge/mainnet/` (`dexlyn_bridge_core` `0x3bedc3…344c` 12/12 +
  `hyper_coin`/DexlynUSDC `0x8f7d16…3458b` 1/1) from `DexlynLabs` repos and
  frontend-verified mainnet addresses. SupraNS is part of Dexlyn products;
  its repo addresses (`0x5b3e…`, `0x87d7…`), product UniversalRouter
  (`0xda93…`), tokenomics testnet (`0xf91f…`), fee collector (`0x5890…`),
  bridge testnet, and econia (`0x7b00…`) have 0 mainnet modules and were not
  added. Sources/licenses/extraction notes are in `dexlyn/README.md`.
- **Solido completed** (task 7): added Grow `vault_core` at
  `0x9176…3637` from mainnet ABI (`solido/cdp/sources/vault_core.move`; all 29
  structs, 71 functions). Correction to earlier wording: a local `vault_core`
  already existed under `solido/vault/` at Flow's `vault = 0x8184…f53c`
  (`$stSUPRA`); the earlier "missing `vault_core`" meant it was not declared
  at the Cash/Grow deployer `0x9176…3637`, which is Grow's separate
  `vault_core` (`$bCASH`). Cash `$CASH` is
  `0x9176…3637::cdp_multi::CASH`. Local `cash_flow::flow` in `solido/flow/`
  is not on mainnet and is kept as deprecated/legacy/unpublished
  (`solido/flow/README.md`); coverage for both deployers now has 0 missing
  modules (`extra: ["flow"]` only). Upstream `Solido-Money` repos checked:
  `safv-core` `0xdd7021…7ca6` (0 mainnet modules, open framework),
  `veSOLID` `0x8c23…3fbf` (0), `SOLID`/`solid-genesis-airdrop` `vesting_solid`
  `0x6816…9731` (0); `SOLID` `merkle_supra` `0xdccd…faf4::airdrop` is real
  on mainnet (1/1) and was added under `solido/airdrop/` from the deployed
  ABI (current master source is a newer multi-claim version). Details and
  attribution in `solido/README.md`.
- **supWARs added**: 31/31 modules under `supwars/escrow/` (6), `supwars/floor/`
  (2), and `supwars/dex/` (23) reconstructed from mainnet ABIs (signatures and
  structs only). Protocol addresses, docs, and testnet note are in
  `supwars/README.md`.
- **Supralend added** (task 8): all 7 mainnet modules (`res`, `pool`, `config`,
  `points`, `rewards`, `log_exp_math`, `fixed_point64`) reconstructed from the
  mainnet ABI at `0x34a7…9439` under `supralend/sources/` (signatures and
  structs only, `abort 0` bodies). No published Move source repo was found; the
  `Supralend` GitHub org has only the TypeScript `supra-agent-kit`. Testnet
  address and docs are in `supralend/README.md`. Coverage verified with
  `python3 scripts/check_interface_coverage.py` (7/7, no missing or extra).
- **HypeMarket added** (task 9): all 13 mainnet modules reconstructed from the
  mainnet ABIs — Core `0xbe08…2da8` (11 modules) under `hypemarket/core/` and
  Helper `0x6006…6151` (2 modules) under `hypemarket/helper/` — signatures and
  structs only, `abort 0` bodies. Documented `market` entry/view functions
  (`buy_with_coin`, `sell`, `redeem`, `calculate_purchase_cost`,
  `calculate_sale_return`, `get_prices`, `get_supplies`, `get_market_data`),
  `market_config_manager` fee views, and `market_helper` summary/impact views
  were cross-checked against the ABI and match. No published Move source repo
  was found (GitHub org only has DefiLlama adapters/TypeScript); Toonies NFT is
  a collection, not a module package. Coverage verified with
  `python3 scripts/check_interface_coverage.py` (11/11 + 2/2, no missing or
  extra). Details in `hypemarket/README.md`.
- **LeoEx added** (task 10): all 9 mainnet modules (`LEO`, `ido`, `otc`, `core`,
  `repo`, `leoex`, `PRELEO`, `leobond`, `leomarket`) reconstructed from the
  mainnet ABI at `0x83e6…4a12` under `leoex/sources/` (signatures and structs
  only, `abort 0` bodies). No official docs or Move source repo was found
  (SupraScan only exposes the ABI tab; SupraTools and RBB Gateway are
  third-party indexers), so this is marked a reconstructed interface.
  Coverage verified with `python3 scripts/check_interface_coverage.py` (9/9, no
  missing or extra). Details in `leoex/README.md`.

### Final contract-presence matrix (Task 11, 2026-12-16)

Every project listed in this tracker is resolved to one of: **has Move contracts
(local folder)**, **EVM only**, **API / off-chain only**, **dead / inactive**,
or **no public contracts found**. No empty protocol folders were created.

| Project | Final status | Evidence / notes |
|---|---|---|
| **Crystara** | Has Move contracts — `crystara/` | Mainnet package `0xfd566b0…63b85`, 11/11 modules ABI-extracted. `Crystara-Markets` Move repos are partial/test-version (`BlindBoxMarketplaceV1`, `Crystara_Airdrop`, `Crystara-0x4IndexerViewModule`, `Burn`; no license file); `supra-multiwallet` and `supra_bcs_utility_hook` are TypeScript. Docs/API at https://docs.crystara.trade/ remain off-chain. |
| **AI Garden** | Has Move contracts — `aigarden/` | Litepaper (updated 2026-09-19) confirms all launched collections run on Supra Move VM. Frontend bundle maps 10 mainnet package addresses (each one module: 7 collection mints, 2 `PaidFeaturesMint` deployments, `DPFEMarketplace`); 10/10 verified and ABI-extracted. No public Move source repo found; backend `/api/*` only. |
| **Deri V4** | Has Move contracts on Supra — `deri/` (EVM on other chains) | Supra deployment is Move, not EVM: repo `deri-protocol/deriprotocol-v4-supra` (`feat/coin-wrapper`, commit `125ba916…`, no license file) + DefiLlama Supra adapter's `0x83e22cb3…b05f87::vault::st_total_amount`. Mainnet package has 10/10 modules matching repo names; ABI-extracted. Its EVM addresses on other chains are documented separately at docs.deri.io. |
| **SupraNS** | Has Move contracts — `dexlyn/products/supra_names*/{mainnet,testnet}/` | Covered in Task 6 as a Dexlyn product: `supra_names = 0x944f432f…d776c2f1` (5/5 non-test; `v2_1_test_utils` filtered) and `supra_names_router = 0x41aa7e05…6ea920` (1/1). No top-level `suprans/` folder. |
| **Citadel Vaults / CommonFund** | Citadel has Move contracts — `supra/POEL/`; CommonFund off-chain only | `citadel_vault` lives inside `dfmm_framework` at `0xda20f7d0…146f932` and is covered by the POEL address audit. CommonFund's sale platform is off-chain (https://common.fund/supra-citadel). |
| **ToonSwap** | EVM only — `evm/toonswap/` | Solidity contracts on SupraEVM; docs list 8 addresses and MetaMask/SupraEVM instructions. Repo `ToonswapSupra/toonswap-contracts` ships sources only; `evm/toonswap/abis/` holds ABIs compiled from those sources with solc 0.6.12. Not in Move manifest/checker. |
| **SupRage** | API / off-chain only | Docs (`https://doc.suprage.app`) describe a Market Intelligence Terminal; Transparency page states there is no smart contract, swap fee is applied through Atmos aggregator (`0xc5466d85…bd77d9`) and subscription is a plain native SUPRA transfer (`0xd163499f…0e69f1`). Frontend bundle has no Move package. |
| **Pump It** | Inactive / shut down — no public Move interface found | Team announced shutdown effective 20 Feb 2026; `pumpit.pro` / `pumpit.fun` now serve a GoDaddy parked lander; no docs, repo or public launchpad package address found. |
| **Evo / EvoSwap** | Dead / inactive | `evo.market` is an expired Namecheap parking page (2026-12-16); `app.evo.market` fails TLS; no docs/repo/package address found. |
| **TradePort** | API / off-chain only | `https://tradeport.xyz/docs` documents the TradePort NFT Data GraphQL API + Sui TypeScript trading SDK; docs contain no Supra Move contracts or Supra chain page. No public Move repo found. |
| **Spikey.fun** | Has Move contracts — `hoglet/` | Former Hoglet brand; covered by the existing Hoglet folders. No separate folder. |
| **SupraLiquid** | No public contracts found (upcoming) | Listed as coming soon; watchlist only. |
| **RBB Gateway / Synthwav / SupraTools** | API / off-chain only | Indexers, data APIs and explorers (documented in section 4); no protocol Move folders. |
| **Maymun DAO** | No public contracts found | Listed on Supra ecosystem; no docs or Move package address found. |
| **StarKey / Nightly Wallet / Cross-chain aggregators** | Not protocol interfaces | Wallets / multi-chain aggregators; no native Move interfaces. |

### Task 11 audit notes

- **Crystara added**: 11/11 mainnet modules at `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85`
  reconstructed from ABI (`crystara/sources/`). Upstream `Crystara-Markets`
  Move repos contain partial/testnet modules (`BlindBoxAdminContract_Crystara_TestV17`,
  `BlindBoxContract_Crystara_TestV17`, `airdrop` + tests, `object_query`,
  `burner_v1`); mainnet `crystara_blindbox_v1`, `crystara_admin_blindbox_v1`,
  marketplaces, LST and game modules are not in those repos, so all interfaces
  are ABI-extracted (`abort 0`).
- **AI Garden added**: 10 mainnet packages / 10 modules under `aigarden/`,
  sourced from the frontend bundle constants and confirmed by RPC module lists.
  All are ABI-extracted (`abort 0`); no public repo/source found.
- **Deri V4 (Supra Move) added**: 10/10 mainnet modules at
  `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87`
  under `deri/`; confirmed via DefiLlama Supra adapter and matching RPC module
  names against `deriprotocol-v4-supra` (`feat/coin-wrapper`). Interfaces
  ABI-extracted (`abort 0`); other-chain Deri V4 deployments are EVM.
- ABIs generated from the upstream Solidity sources (no explorer API/compiler
  install needed: solc 0.6.12 was downloaded to `/tmp/opencode` for this build
  and is not committed); excluded from Move manifest/checker.
- Coverage verified with `python3 scripts/check_interface_coverage.py`:
  crystara 11/11, aigarden 10x1/1, deri 10/10, all existing protocols unchanged;
  no `ERR` entries and 0 missing for every manifest entry. Unit tests
  `python3 -m unittest discover -s scripts -v`: 6 tests pass.

---

## 3. Missing interfaces — priority backlog

| Priority | Protocol | Category | Docs / links | Interface notes | Status |
|---|---|---|---|---|---|
| **1** | **supWARs** — The Floor (L1), WARs DEX (L2), Arena (L3) | Launchpad + DEX + GameFi | https://supwars.fun · https://play.supwars.fun/docs · https://floor.supwars.fun/docs/developers · indexers: https://floor-testnet.supwars.fun/docs/indexers · DEX audit trail: https://play.supwars.fun/audit | Present under `supwars/`: Escrow/Play `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b` (6/6), Floor `0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61` (2/2), WARs DEX/raise `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48` (23/23). House token `0xb50c07698cec3f5d967ab9b295321ae02401b5d9d23b468810b0ac1f89dc3602`; operator `0x817356da79f3cd562efbb4460d170dde26b75699e927ed4a0ee720441b42daae`; treasury `0x50987fc421cea6441a68ba97f04bea9b892e02364e6c461fee7f750feb6ed540`. Testnet Floor/DEX `0x91f7cccc9b6924d3b38d0c6c77b7037ed373ebd1ca3f1452c7c5f051c6eac3b2`. | `present` |
| 2 | **Supralend** | Lending / money market, margin, looping | https://supralend.gitbook.io/supralend · contract addresses: https://supralend.gitbook.io/supralend/products/money-market/contract-addresses | Present under `supralend/`: Mainnet Core `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439` (7/7 modules: `res`, `pool`, `config`, `points`, `rewards`, `log_exp_math`, `fixed_point64`); testnet `0x048d8e86f3610ca2ad4d79011ae1ddc848923156a06972a769f2e990ceb7e989`. ABI-extracted interfaces; no published Move source. | `present` |
| 3 | **Evo / EvoSwap** | Concentrated liquidity DEX (CLMM) | https://app.evo.market | `evo.market` is an expired Namecheap parking page and `app.evo.market` fails TLS (checked 2026-12-16); no docs/repo/package address found. | `dead/inactive` |
| 4 | **LeoEx** | DEX | No official docs/repo found · third-party: https://supratools.app/move-dex/leoex/ · https://suprascan.io/address/0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12 | Present under `leoex/`: Mainnet package `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12` (9/9 modules: `LEO`, `ido`, `otc`, `core`, `repo`, `leoex`, `PRELEO`, `leobond`, `leomarket`). ABI-extracted interfaces; no published Move source or official docs found; uses wrapped tokens and constant-product pools (per SupraTools). | `present` |
| 5 | **SupRage** | DEX aggregator + data infrastructure | https://doc.suprage.app · https://www.suprage.app | Docs explicitly state no smart contract: swap fee routed through Atmos aggregator address and subscription is a plain native SUPRA transfer; off-chain terminal/API only. | `API / off-chain only` |
| 6 | **HypeMarket** | Prediction market | https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs · https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs/developers/bot-trading-guide · https://github.com/HypeMarket-Protocol · https://beta.hypemarket.trade | Present under `hypemarket/`: Core `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8` (11/11 modules: `market`, `acl_manage`, `fee_handler`, `error_config`, `market_events`, `outcome_token`, `lslmsr_dynamic`, `market_factory`, `outcome_factory`, `alpha_curve_config`, `market_config_manager`); helper `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151` (2/2: `boost_vault`, `market_helper`). ABI-extracted interfaces; bot guide entry/view signatures cross-checked. | `present` |
| 7 | **ToonSwap** | AMM DEX + prediction market on **SupraEVM** | https://toonswaps-organization.gitbook.io/toonswap · smart contracts: https://toonswaps-organization.gitbook.io/toonswap/support/smart-contracts · https://github.com/ToonswapSupra/toonswap-contracts | EVM only: docs list 8 Solidity addresses on SupraEVM; addresses, source mapping and compiled ABIs under `evm/toonswap/` (`abis/`, solc 0.6.12 from upstream sources). Outside Move manifest/checker. | `EVM only` |
| 8 | **Deri V4** | Options / derivatives (multi-chain) | https://deri.io · https://docs.deri.io/library/list-of-smart-contracts · https://github.com/deri-protocol/deriprotocol-v4-supra | Present under `deri/`: Supra deployment is Move at `0x83e22cb3…b05f87` (10/10 modules, ABI-extracted); other chains are EVM. | `present` |
| 9 | **Citadel Vaults / CommonFund** | Yield vaults + token allocations | https://common.fund/supra-citadel | `citadel_vault` extracted from mainnet ABI at `supra/POEL/mainnet/sources/citadel/citadel_vault.move` (shared `dfmm_framework` `0xda20…f932` package); CommonFund sale platform itself is off-chain. | `present` |
| 10 | **SupraLiquid** | Perp DEX (upcoming) | https://supra.com/ecosystem/top-defi-dapps-on-supra-2026 | Coming soon; no public contracts yet. Watchlist only. | `missing` |
| 11 | **Pump It** | Memecoin launchpad | https://supra.com/ecosystem/projects | Team announced shutdown effective 20 Feb 2026; `pumpit.pro`/`pumpit.fun` are parked lander pages; no docs/repo/public launchpad package found. | `inactive / no public interface` |
| 12 | **SupraNS** | Naming service / NFT domains (Dexlyn team) | https://suprans.id · https://github.com/DexlynLabs/dexlyn_products_interface | Mainnet `supra_names = 0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1` (6 modules incl. `v2_1_test_utils`: `v2_1_config`, `v2_1_domains`, `v2_1_price_model`, `v2_1_token_helper`, `v2_1_string_validator`) and router `supra_names_router = 0x41aa7e05da1d6f014a59247d06c1832fc4437964b8d21e1f8df7a464f06ea920` (`router`); interfaces under `dexlyn/products/supra_names*/{mainnet,testnet}/` (part of Dexlyn product suite, see `dexlyn/README.md`). | `present` |
| 13 | **AI Garden** | AI-generated NFTs / collections + marketplace | https://aigarden.art · https://docs.aigarden.art | Present under `aigarden/`: 10 mainnet packages / 10 modules (`KaibutsuMint`, `MamoruMint`, `TinyLegendsMint`, `YomikaiRelicsMint`, `DreamProtocolMint`, `FracturedEchoMint`, `PostcardsMint`, 2x `PaidFeaturesMint`, `DPFEMarketplace`), ABI-extracted; all launched collections run on Supra Move VM. | `present` |
| 14 | **Crystara** | NFT marketplace, blind boxes, indexed data | https://crystara.trade · https://docs.crystara.trade/ | Present under `crystara/`: mainnet package `0xfd566b0…63b85`, 11/11 modules ABI-extracted; upstream partial repos in `Crystara-Markets`. API/indexer docs remain off-chain. | `present` |
| 15 | **TradePort** | Multi-chain NFT marketplace + data API/SDK | https://tradeport.xyz/docs | GraphQL NFT Data API + Sui TypeScript trading SDK; docs contain no Supra Move contracts. | `API / off-chain only` |
| 16 | **Maymun DAO** | NFT collection + DAO | https://supra.com/ecosystem/projects | No docs/contracts or public Move package found. | `no public contracts found` |

---

## 4. NFT, gaming, infrastructure & data services (docs/API first)

| Project | Category | Links | Interface note |
|---|---|---|---|
| **Crystara** | NFT marketplace, blind boxes, indexed NFT data | https://crystara.trade · https://docs.crystara.trade/ (Marketplace API, indexer, SDK) | Move interfaces pulled under `crystara/` (11/11 mainnet modules). REST API + SDK remain off-chain. |
| **TradePort** | Multi-chain NFT marketplace & API/SDK | https://tradeport.xyz · https://tradeport.xyz/docs | API/off-chain only: GraphQL NFT Data API + Sui TypeScript trading SDK; no Supra Move contracts in docs. |
| **AI Garden** | AI-generated NFTs / on-chain saga | https://aigarden.art · https://docs.aigarden.art | Move interfaces pulled under `aigarden/` (10 packages / 10 modules, ABI-extracted). Backend remains off-chain. |
| **Maymun DAO** | NFT collection + DAO | https://supra.com/ecosystem/projects | No public docs/Move contracts found. |
| **Spikey.fun** | Meme/community ecosystem (Hoglet's origin) | https://spikey.fun · https://docs.hoglet.xyz/docs/protocol/faq | Largely covered by existing `hoglet/` interfaces. |
| **StarKey** | Official Supra wallet | https://starkey.app · https://docs.starkey.app | Wallet integration docs, not a protocol interface. |
| **Nightly Wallet** | Multi-chain wallet (Supra support) | https://supra.com/ecosystem/projects | Wallet integration. |
| **SupraScan** | Block explorer | https://suprascan.io | Use to inspect mainnet package modules, events, and function calls. |
| **SupraNova.ai** | iAssets explorer / ecosystem site | https://supranova.ai · https://supranova.ai/iassets | Check iAssets data pages. |
| **RBB Gateway** | Indexed Supra REST API (trades, OHLC, holders, volume, etc.) | https://rbbgateway.com | Off-chain data API; requires API key. |
| **Synthwav** | Trading terminal, portfolio, token intelligence (TIP) | https://synthwav.io · https://supradapps.com | Off-chain API/data service for Supra tokens and DEXs. |
| **SupraTools** | DEX/pools explorer for Supra Move DEXs | https://supratools.app | Useful for discovering packages and modules (e.g. LeoEx). |
| **Cross-chain aggregators** | Houdini Swap, RocketX, Kana Labs | listed on https://supra.com/ecosystem/projects | Multi-chain aggregators, not native Move protocols. |

---

## Suggested workflow for each new protocol

1. Read the product + developer/integration docs from the tables above.
2. Find the mainnet package address (docs contract page, `suprascan.io/address/<addr>?tab=modules`, or SupraTools).
3. Pull the published source if available; otherwise reconstruct interface modules that preserve the public `entry` / `view` function signatures and relevant structs/types.
4. Create `<protocol>/` with a `Move.toml` using the protocol's named address and the `SupraFramework` dependency (`rev = "dev"`), following `.cursorrules` (`supra_framework::`, never `aptos_framework::` in new code).
5. Update the tables in this file: status, local path, addresses, docs, and gaps.
6. Keep a short note in the protocol folder when source is reconstructed vs. upstream-published.
