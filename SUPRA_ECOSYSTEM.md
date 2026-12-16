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
| `docs/API only` | Off-chain / EVM / API / infrastructure; no Move interface pulled yet |

---

## Repo map

| Folder | Protocol | What is inside |
|---|---|---|
| `atmos/` | Atmos Protocol | Aggregator, AMM liquidity pool, launchpad |
| `dexlyn/` | Dexlyn | Swap, LP coin, CLMM + IntegerMate math |
| `hoglet/` | Hoglet (formerly Spikey) | AMM, router, oracle, staking, launcher, NFT wrapper, vault, DAO suite |
| `solido/` | Solido Money | CDP / Cash, Flow liquid staking, Vault |
| `supra/` | Supra core services | DORA oracle (multi-chain), dVRF (multi-chain), PoEL / iAssets / DFMM |

---

## 1. Supra core protocol interfaces

| Protocol / product | Local path | Mainnet address(es) / modules | Docs | Status |
|---|---|---|---|---|
| Supra Oracles (DORA price feeds, pull + push) | `supra/dora/` — Supra L1, Aptos, Sui, Movement M1/M2 | Supra L1 `supra_oracle = 0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150` | https://docs.supra.com/oracles/overview · https://docs.supra.com/oracles/data-feeds/push-oracle | `present` |
| Supra dVRF (verifiable randomness) | `supra/dvrf/` — Supra L1 + Aptos, mainnet/testnet | Supra L1 `supra_addr = 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae` | https://docs.supra.com/dvrf/overview | `present` |
| PoEL / iAssets / DFMM (Proof of Efficient Liquidity) | `supra/POEL/` — mainnet + testnet; deps: `hypernova_core`, `access_control`, `supra_oracle` | Mainnet `dfmm_framework = 0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932` | https://docs.supra.com/proof-of-efficient-liquidity-poel/overview · https://github.com/Entropy-Foundation/IntraLayer | `present` |
| Supra Automation / AutoFi | — | Registry module not pulled yet | https://docs.supra.com/automation · https://autofi.supra.com | `missing` |
| SupraNova Bridge (cross-chain messaging & token bridge) | Only `hypernova_core` dependency inside `supra/POEL/` | Dedicated bridge interface not pulled yet | https://docs.supra.com/supranova | `partial` |
| SupraEVM / cross-VM transfers | — | Solidity/EVM side; predeployed & system contracts | https://docs.supra.com/network/evm · https://docs.supra.com/network/cross-vm-transfers | `docs/API only` |
| Supra AI Agents | — | Not an interface package | https://docs.supra.com/ai-agents | `docs/API only` |
| Supra Containers / microchains | — | Infrastructure; no public Move interface tracked yet | https://supra.com/vertical-integration/ | `docs/API only` |
| Native Supra Staking | — | Staking interface not pulled | https://supra.com/data/validators | `missing` |
| Supra Framework, CLI & SDKs (baseline for all Move packages) | Dependency `SupraFramework` (Entropy-Foundation/aptos-core, rev `dev`) in each `Move.toml` | — | https://docs.supra.com/network/move · https://github.com/Entropy-Foundation/supra-ts-sdk | `present` (as dependency) |

---

## 2. Ecosystem dApps with interfaces in this repo

| Protocol | Local path & coverage | Mainnet package / module addresses | Docs & code | Status |
|---|---|---|---|---|
| **Atmos Protocol** | `atmos/aggregator/` (smart router), `atmos/liquidity_pool_and_launchpad/` (`coin_entry`, `entry`, `launchpad`, `liquidity_pool`) | Aggregator `atmos_aggregator = 0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8`<br>Swap/launchpad `atmos_swap = 0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234` | https://knowledge.atmos.ag/ · https://atmos.ag · https://github.com/AtmosExchange | `present` (aggregator + AMM/launchpad); verify Token Studio / other newer modules |
| **Dexlyn** | `dexlyn/swap/` (router, curves, LP coin), `dexlyn/clmm/DexlynClmm/` + `IntegerMate/` (CLMM, positions, fee tiers, partner) | CLMM `dexlyn_clmm = 0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502`<br>Swap `dexlyn_swap = 0xdc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8`<br>LP `dexlyn_swap_lp = 0x22a28a1b5264935d4778d542b1e84bca8879cf78f6183e1a9429b56a40a1a7c4` | https://docs.dexlyn.com/ · https://dexlyn.com · https://github.com/DexlynLabs/CLMM_Dex · https://github.com/DexlynLabs/dexlyn_swap_interface | `partial` (swap + CLMM; perps, launchpad, bridge, SupraNS not pulled) |
| **Hoglet** (formerly Spikey) | `hoglet/amm/` (factory, pair, router, zap, flash loans, oracle, price aggregator, staking), `hoglet/launcher/`, `hoglet/stake_fa/`, `hoglet/nft_wrapper/`, `hoglet/vault/`, `hoglet/dao/*` (boost, factory, genesis, libs, router, scripts, tax router, tokens, views) | AMM/staking `spike_amm = 0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083`<br>HOGL `0x2ff2ca7683cde2e2d4acb53c3e1c52114b4f8a80a86bac2a065a6d487436ac1d`<br>Vault `0x06dc465fc9c70df95df1e1c0b1fb44d72d70a2f0479dd8ee8158e79e8a6f171a`<br>Full DAO/launcher address list: each `Move.toml` | https://docs.hoglet.xyz/docs · https://hoglet.xyz · https://github.com/hoglet-DAO/amm_contracts · https://github.com/hoglet-DAO/DAO_contracts · https://github.com/hoglet-DAO/hoglet-sdk | `present` (broad coverage) |
| **Solido Money** | `solido/cdp/` (CASH minting, positions, oracles, strategy core), `solido/flow/` (liquid staking), `solido/vault/` (strategy core, delegation, staking, validator) | SOLIDO / `cash_flow = 0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637`<br>Vault `vault = 0x81846514536430ea934c7270f86cf5b067e2a2faef0e91379b4f284e91c7f53c` | https://solido-money.gitbook.io/solido · https://solido.money · https://github.com/Solido-Money | `partial` (Cash/CDP, Flow, Vault; Lend not present) |

---

## 3. Missing interfaces — priority backlog

| Priority | Protocol | Category | Docs / links | Interface notes | Status |
|---|---|---|---|---|---|
| **1** | **supWARs** — The Floor (L1), WARs DEX (L2), Arena (L3) | Launchpad + DEX + GameFi | https://supwars.fun · https://play.supwars.fun/docs · https://floor-testnet.supwars.fun/docs/developers · indexers: https://floor-testnet.supwars.fun/docs/indexers · DEX audit trail: https://play.supwars.fun/audit | Move modules on Supra L1. Floor developer docs mention a Move module, view functions, events, stages and units. Add under `supwars/` first. | `missing` |
| 2 | **Supralend** | Lending / money market, margin, looping | https://supralend.gitbook.io/supralend · contract addresses: https://supralend.gitbook.io/supralend/products/money-market/contract-addresses | Core testnet address listed in docs: `0x048d8e86f3610ca2ad4d79011ae1ddc848923156a06972a769f2e990ceb7e989`; mainnet address also on the contract-addresses page. | `missing` |
| 3 | **Evo / EvoSwap** | Concentrated liquidity DEX (CLMM) | https://app.evo.market | Docs / GitHub not found yet; listed as EVO on DefiLlama (Supra). Look for Move package address on SupraScan. | `missing` |
| 4 | **LeoEx** | DEX | SupraScan observed `leoex::router` at `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12` · https://supratools.app/move-dex/leoex/ | Official docs not found yet. Uses wrapped tokens and constant-product pools (per SupraTools). | `missing` |
| 5 | **SupRage** | DEX aggregator + data infrastructure | https://www.suprage.app/docs · https://www.suprage.app/docs/glossary · https://www.suprage.app/docs/data-infrastructure | Aggregates across Atmos, Dexlyn, WARs DEX, Hoglet, LeoEx, EvoSwap. Confirm whether routing is on-chain, off-chain, or both. | `missing` |
| 6 | **HypeMarket** | Prediction market | https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs · https://github.com/HypeMarket-Protocol · https://beta.hypemarket.trade | Has a bot trading guide: read quotes/prices via view functions, buy/sell/redeem via Move entry functions. Markets resolved from Supra DORA where applicable. | `missing` |
| 7 | **ToonSwap** | AMM DEX + prediction market on **SupraEVM** | https://toonswaps-organization.gitbook.io/toonswap · smart contracts: https://toonswaps-organization.gitbook.io/toonswap/support/smart-contracts · https://toonswap.xyz · https://github.com/ToonswapSupra/toonswap-contracts | Solidity/EVM contracts, not Move. Keep separate from Move interfaces if added. | `missing` |
| 8 | **Deri V4** | Options / derivatives (multi-chain) | https://deri.io | Not native Move; verify the Supra deployment (likely EVM) before pulling interfaces. | `missing` |
| 9 | **Citadel Vaults / CommonFund** | Yield vaults + token allocations | https://common.fund/supra-citadel | Interface docs not found yet; likely platform-managed. | `missing` |
| 10 | **SupraLiquid** | Perp DEX (upcoming) | https://supra.com/ecosystem/top-defi-dapps-on-supra-2026 | Coming soon; no public contracts yet. Watchlist only. | `missing` |
| 11 | **Pump It** | Memecoin launchpad | https://supra.com/ecosystem/projects | Dedicated docs/contracts not found yet. | `missing` |
| 12 | **SupraNS** | Naming service / NFT domains (Dexlyn team) | https://suprans.id | Likely built with Dexlyn / Move token objects; check SupraScan for package address. | `missing` |

---

## 4. NFT, gaming, infrastructure & data services (docs/API first)

| Project | Category | Links | Interface note |
|---|---|---|---|
| **Crystara** | NFT marketplace, blind boxes, indexed NFT data | https://crystara.trade · https://docs.crystara.trade/ (Marketplace API, indexer, SDK) | REST API + SDK docs; Move contracts not pulled. |
| **TradePort** | Multi-chain NFT marketplace & API/SDK (includes Supra) | https://tradeport.xyz · https://tradeport.xyz/docs | GraphQL/REST data API + TypeScript SDK; Move contracts not pulled. |
| **AI Garden** | AI-generated NFTs / on-chain saga | https://aigarden.art | Docs/contracts TBD. |
| **Maymun DAO** | NFT collection + DAO | https://supra.com/ecosystem/projects | Docs/contracts TBD. |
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
