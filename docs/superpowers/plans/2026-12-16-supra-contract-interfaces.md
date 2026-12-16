# Supra Contract Interfaces Completion Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Complete and verify the on-chain interface inventory for every live Supra protocol, closing the gaps in existing folders (`atmos/`, `dexlyn/`, `hoglet/`, `solido/`, `supra/`) and adding the missing Move protocols, starting with `supwars/`.

**Architecture:** Use the Supra mainnet REST/RPC API to enumerate every module and its ABI for each verified package address, pull upstream source when a protocol publishes it, and keep a per-protocol folder containing only public structs and function signatures (`abort 0` bodies for closed-source interfaces). Track coverage in `SUPRA_ECOSYSTEM.md` and verify with a small coverage checker that compares on-chain modules to local modules.

**Tech Stack:** Move (Supra MVM), Supra Framework (`rev = "dev"`), Supra REST API (`rpc-mainnet.supra.com`), Python 3 + `curl`/`jq` for ABI discovery and coverage checks, Git.

**Spec:** `SUPRA_ECOSYSTEM.md`

## Global Constraints

- New Move code must use `supra_framework::`, never `aptos_framework::` (per `.cursorrules`).
- Do not delete existing modules. If a local module is not on mainnet, mark it deprecated/legacy in its folder README instead.
- Closed-source protocols: keep signatures/types only (`abort 0` bodies), do not claim source is original. Open-source repos: keep their license and attribution.
- Supra RPC details verified on 2026-12-16:
  - Module list: `GET https://rpc-mainnet.supra.com/rpc/v1/accounts/{address}/modules` — paginated, pass the previous `.Modules.cursor` as `?start=<cursor>` until the page is empty.
  - Module ABI: `GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module_name}` (returns `exposed_functions`, `structs`, etc.; v1 `/module/` is 404).
- Only add folders for protocols with actual contracts/ABIs. Off-chain apps/APIs stay documented in `SUPRA_ECOSYSTEM.md` only.

## Review Focus

- A module list fetched without pagination silently misses up to 20+ modules (this already happened for Hoglet AMM); always verify `cursor` paging.
- Newer/active package addresses differ from older local manifests (Hoglet NFT Wrapper, Solido Flow/Grow, supWARs Floor vs DEX); never overwrite an old address without checking docs and on-chain modules.
- Module names are not unique across addresses (e.g., `vault_core` exists at both Solido addresses; `pool` exists in several protocols); compare per address, not globally.
- Some "protocols" are EVM/Solidity, off-chain APIs, or dead (ToonSwap EVM, SupRage terminal, Evo domain expired); record that status instead of creating empty Move folders.
- Supra core packages contain sibling services under the same address (e.g., `dfmm_framework` mainnet hosts POEL, SupraNova bridge, Citadel vault modules); map modules by name, not just by address.

---

## Verified findings (2026-12-16)

### Existing folders — actual coverage vs mainnet

| Folder | On-chain addresses checked | Gaps found |
|---|---|---|
| `supra/dora/` | Supra L1 mainnet `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150` | Mainnet has 15 modules; local has 5. Missing protocol-facing: `price_aggregator`, `supra_oracle_verifier`, `supra_price_feed`; helper modules: `bcs`, `enumerable_map*`, `enumerable_set*`, `merkle_tree`, `ring_buffer`. |
| `supra/dvrf/` | Supra L1 mainnet `0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae` | Mainnet has 5 modules; local has 2. Missing: `free_node`, `supra_util`, `teen_patti`. |
| `supra/POEL/` | Mainnet `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932` | Mainnet has 26 modules; local has 9. Missing: `citadel_vault`, `fee_operator`, `hypernova_core`, `hypernova_core_from_supra`, `merkle_tree`, `merkle_tree_distribution`, `rbac`, `simple_voting`, `token_bridge_codec`, `token_bridge_service`, `token_vault`, `vesting_with_drip`, `wrapped_token_deployer`, `eth_types`, `helpers`, `message_types`, `proof_verifier`. Also verify local `evm_hypernova_adapter` (not seen on mainnet). |
| `supra/` | `0x1::automation_registry` exists (53 exposed functions) | No local `automation` interface folder yet. |
| `atmos/` | Aggregator `0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8`; Swap/launchpad `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234` | Aggregator: 5 on-chain vs 1 local (`atmos_multi_send`, `atmos_swap_aggregator`, `cash_stake_wrapper`, `resource_account_agg` missing). Swap: 16 on-chain vs 4 local (12 missing, including `lp_factory`, `poel_reward_manager`, `reward_accumulator`, `stable_math`, `weighted_math`, `dispatchable_fa_store`, `fixed_point64`, `log_exp_math`, `math_helper`, `coin_utils`, `resource_account*`). |
| `dexlyn/` | CLMM `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502`; Swap `0xdc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8`; LP `0x22a28a1b5264935d4778d542b1e84bca8879cf78f6183e1a9429b56a40a1a7c4` | LP matches 1/1. CLMM: 29 on-chain vs 20 local; missing `calculator`, `fetch_clmm_price`, `fetcher`, `iasset_reward`, `iasset_reward_distribution`, `liquidity`, `rewarder`, `swap_router`, `swap_scripts`; local modules not on mainnet: `clmm_router`, `position_nft`, `full_math_u128`, `full_math_u64`. Swap: 12 on-chain vs 3 local; missing `coin_helper`, `dao_storage`, `emergency`, `liquidity_pool`, `lp_account`, `math`, `scripts`, `stable_curve`, `uq64x64`. Also `DexlynLabs` repos `dexlyn_perp_contracts`, `dexlyn_products_interface`, `bridge-repo` are not in local repo. |
| `hoglet/` | Active packages from docs (`docs.hoglet.xyz/en/docs/developers/addresses`) | Core DAO/AMM mostly present, but not complete: AMM `0x3045…3083` missing `amm_oracle_v2`, `liquidity_amounts`, `liquidity_math`, `sqrt_price_math`, `stake_fa_config`, `tick_bitmap`, `token_utils`, `validation` (plus dependency libs); `dao_router` missing `dao_treasury`; launcher `hoglet_core` missing `asset_manager`, `launch_vault`, `math`, `migration`, `pool`; `dao_factory` missing `herald`, `jubilee`; local `amm_zap` not on mainnet. Active packages missing entirely: NFT Wrapper `0x819e8ff5…8051b` (local has old `0x2926…8d56`), Buffer `0xe085a583…675e24`, Games `0x9b7f4fa1…da246` (dvrf_manager), `0xcc92c44b…13fc0` (flash_loan, lottery_ticket, no_loss_lottery), `0x6cd510b1…be7c3` (supra_raffle), `0xc5892e55…27dcd` (supra_wheel). |
| `solido/` | Flow deployer `0x81846514536430ea934c7270f86cf5b067e2a2faef0e91379b4f284e91c7f53c`; Cash/Grow deployer `0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637` | Flow `0x8184` matches 5/5 local modules (`vault_core`, strategy modules). Cash/Grow `0x9176` has 9 modules including `vault_core` (Grow, `bCASH`), not locally present; local `cash_flow::flow` declared at `0x9176` is not on mainnet (Flow uses `0x8184::vault_core` per docs). |

### Confirmed missing Move protocols and addresses

| Protocol | Package address(es) | Modules found |
|---|---|---|
| **supWARs** | Escrow/Play: `0xb4071d5e855b5cbe97d539ab330f978bd912db4c793de0de610025277bea231b`<br>Floor: `0xf2855c3b749042c34c1b427535d6c6e26047cebc5e91d9e992e04ccbbc586f61`<br>WARs DEX/raise: `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48` | Escrow 6: `cycle`, `escrow`, `up_down`, `draft_wars`, `custom_cups`, `spread_wars`.<br>Floor 2: `arb`, `pad`.<br>DEX/raise 23: `otc`, `grid`, `pool`, `coins`, `loans`, `raise`, `basket`, `bundle`, `orders`, `router`, `fee_usd`, `migrate`, `nft_otc`, `rewards`, `zap_out`, `burnlock`, `wars_pool`, `from_atmos`, `fix_and_add`, `from_dexlyn`, `launch_pool`, `oracle_pool`, `iasset_rewards`. House token (FA) `0xb50c07698cec3f5d967ab9b295321ae02401b5d9d23b468810b0ac1f89dc3602`; operator `0x817356da79f3cd562efbb4460d170dde26b75699e927ed4a0ee720441b42daae`; treasury `0x50987fc421cea6441a68ba97f04bea9b892e02364e6c461fee7f750feb6ed540`. Testnet Floor/DEX `0x91f7cccc9b6924d3b38d0c6c77b7037ed373ebd1ca3f1452c7c5f051c6eac3b2`. |
| **Supralend** | Mainnet `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439` (testnet `0x048d8e86f3610ca2ad4d79011ae1ddc848923156a06972a769f2e990ceb7e989`) | 7: `res`, `pool`, `config`, `points`, `rewards`, `log_exp_math`, `fixed_point64`. Docs: https://supralend.gitbook.io/supralend |
| **HypeMarket** | Core `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8`<br>Helper `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151` | Core 11: `market`, `acl_manage`, `fee_handler`, `error_config`, `market_events`, `outcome_token`, `lslmsr_dynamic`, `market_factory`, `outcome_factory`, `alpha_curve_config`, `market_config_manager`.<br>Helper 2: `boost_vault`, `market_helper`. Docs bot guide confirms `market` entry/view functions. |
| **LeoEx** | `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12` | 9: `LEO`, `ido`, `otc`, `core`, `repo`, `leoex`, `PRELEO`, `leobond`, `leomarket`. |
| **Crystara** (likely Move) | GitHub org `Crystara-Markets` has `BlindBoxMarketplaceV1`, `Crystara_Airdrop`, `Crystara-0x4IndexerViewModule`, `supra-multiwallet` | Confirm repos are Move; extract contracts if available; docs/API at https://docs.crystara.trade/ |

### Investigated / status TBD (do not create empty folders yet)

- **Evo / EvoSwap**: `evo.market` and `app.evo.market` are parked/unreachable as of 2026-12-16; DefiLlama shows ~$0.11 TVL. No docs/repo/package address found. Recheck historical sources before extracting.
- **SupRage**: frontend bundle has no contract addresses; docs describe it as a DEX aggregator/intelligence terminal. Likely off-chain only; verify docs before creating a folder.
- **Pump It**: `pumpit.pro` returned a 114-byte page; no contract/config found yet. Investigate site bundle/older Supra ecosystem links.
- **SupraNS**: `suprans.id` is a Next.js app; package address not extracted yet. Inspect app chunks / SupraScan.
- **ToonSwap**: docs show Solidity addresses (EVM), not Move; repo `ToonswapSupra/toonswap-contracts`. Treat as EVM task if wanted.
- **Deri V4**: multi-chain EVM options; verify whether a SupraEVM deployment exists before doing anything.
- **TradePort**: multi-chain NFT API/SDK (`tradeport.xyz/docs`); no Move contract repo found. Likely API-only; verify.
- **AI Garden**: website only found so far; check for Move package/collection before adding.
- **Citadel Vaults / CommonFund**: `citadel_vault` module exists inside `0xda20f7d0…f932`; handle in core/POEL extraction. CommonFund sale platform itself is off-chain.
- **Spikey.fun**: former Hoglet brand; covered by Hoglet, no separate folder.
- **RBB Gateway / Synthwav / SupraTools**: off-chain data APIs/explorers; document only in `SUPRA_ECOSYSTEM.md`.

---

## File Structure

- Create: `scripts/protocol_addresses.json` — protocol → local folder + package addresses manifest.
- Create: `scripts/check_interface_coverage.py` — paginates RPC module lists and reports on-chain modules missing locally (and local modules not on chain).
- Modify/Create: protocol folders (`supra/automation/`, `supra/dora/`, `supra/dvrf/`, `supra/POEL/`, `supwars/`, `atmos/`, `dexlyn/`, `hoglet/`, `solido/`, `supralend/`, `hypemarket/`, `leoex/`, `crystara/` if Move).
- Create/Modify: each protocol folder gets a short `README.md` listing source repo, license, addresses, extracted vs upstream, and any deprecated modules.
- Modify: `SUPRA_ECOSYSTEM.md` — replace "estimated/missing" entries with verified addresses, contract presence, and coverage status after each task.
- Optional EVM: `evm/toonswap/` with ABIs only after Move work is complete.

---

## Tasks

### Task 1: Coverage audit helper and manifest

**Files:**
- Create: `scripts/protocol_addresses.json`
- Create: `scripts/check_interface_coverage.py`
- Modify: `SUPRA_ECOSYSTEM.md` (record the verified 2026-12-16 contract/address findings)
- Test: run against existing folders and confirm it reports the gaps listed above.

**Interfaces:**
- Produces: CLI `python3 scripts/check_interface_coverage.py [--json]` reading `scripts/protocol_addresses.json`; output per protocol/address: missing modules, extra local modules.

- [ ] **Step 1: Create manifest** with entries for `supra/dora`, `supra/dvrf`, `supra/POEL`, `atmos`, `dexlyn`, `hoglet`, `solido` using the verified addresses above, plus a `"folder"` path and `"protocol"` name. Include only addresses that currently have a local folder; tasks below add new entries as folders are created.
- [ ] **Step 2: Implement checker** that parses each folder's `Move.toml` + `sources/**/*.move` module declarations (`module <named>::<name>`), resolves named addresses from `Move.toml`, fetches on-chain module names with `?start=<cursor>` paging, filters test modules, and prints missing/extra per address.
- [ ] **Step 3: Run checker**

```bash
python3 scripts/check_interface_coverage.py
```

Expected: succeeds and reports the known Hoglet/Atmos/Dexlyn/Solido/Supra gaps from "Verified findings" (no `ERR` entries).

- [ ] **Step 4: Update `SUPRA_ECOSYSTEM.md`** with verified addresses, module lists, and actual coverage gaps from this audit.
- [ ] **Step 5: Commit**

```bash
git add scripts/protocol_addresses.json scripts/check_interface_coverage.py SUPRA_ECOSYSTEM.md
git commit -m "chore: add Supra interface coverage audit"
```

### Task 2: Complete Supra core interfaces

**Files:**
- Create/Modify: `supra/automation/` (`Move.toml`, `sources/automation_registry.move` interface), `supra/dora/supra/mainnet/core/sources/*`, `supra/dvrf/supra/mainnet/sources/*`, `supra/POEL/mainnet/sources/poel/*`, `supra/POEL/mainnet/sources/asset_pool/*`, plus new folders for `supra/supranova/` and `supra/citadel/` if keeping shared-address modules separate.
- Modify: `scripts/protocol_addresses.json`, `SUPRA_ECOSYSTEM.md`.

**Interfaces:**
- Consumes: address/module lists from "Verified findings".
- Produces: local interfaces matching every non-test mainnet module for `0x1::automation_registry`, DORA `0xe394…4150`, dVRF `0x9672…90ae`, POEL/SupraNova/Citadel `0xda20…f932`.

- [ ] **Step 1: Extract Supra Automation** interface from `0x1::automation_registry` ABI (or from `Entropy-Foundation/aptos-core` `supra-framework` source `rev=dev`), preserving public entry/view functions and structs.
- [ ] **Step 2: Pull upstream source** from `Entropy-Foundation/IntraLayer` (POEL/SupraNova) and `Entropy-Foundation/aptos-core` where available; fill missing DORA (`price_aggregator`, `supra_oracle_verifier`, `supra_price_feed`, helper libs), dVRF (`free_node`, `supra_util`, `teen_patti`), and POEL/bridge/Citadel modules from ABI if not in repo. Mark `evm_hypernova_adapter` as legacy/mainnet-checked in README.
- [ ] **Step 3: Add each address to `scripts/protocol_addresses.json`** (Automation at `0x1` is optional since framework has many unrelated modules; record it separately or exclude it from strict coverage).
- [ ] **Step 4: Verify** with coverage checker and spot-check DORA `supra_price_feed` / HypeMarket reused functions:

```bash
curl -s https://rpc-mainnet.supra.com/rpc/v2/accounts/0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150/modules/supra_price_feed | jq '.exposed_functions | length'
python3 scripts/check_interface_coverage.py
```

Expected: no protocol-facing missing modules for the four addresses; checker output shows zero missing (helper libs included if declared/used).

- [ ] **Step 5: Update `SUPRA_ECOSYSTEM.md` and commit.**

### Task 3: Add supWARs interfaces

**Files:**
- Create: `supwars/escrow/Move.toml`, `supwars/escrow/sources/{cycle,escrow,up_down,draft_wars,custom_cups,spread_wars}.move`
- Create: `supwars/floor/Move.toml`, `supwars/floor/sources/{arb,pad}.move`
- Create: `supwars/dex/Move.toml`, `supwars/dex/sources/{otc,grid,pool,coins,loans,raise,basket,bundle,orders,router,fee_usd,migrate,nft_otc,rewards,zap_out,burnlock,wars_pool,from_atmos,fix_and_add,from_dexlyn,launch_pool,oracle_pool,iasset_rewards}.move`
- Create: `supwars/README.md` with addresses, docs links (`https://play.supwars.fun/docs`, `https://floor.supwars.fun/docs/developers`), house token/operator/treasury, testnet note.
- Modify: `scripts/protocol_addresses.json`, `SUPRA_ECOSYSTEM.md`.

**Interfaces:**
- Produces: all public structs/entry/view signatures from the three mainnet packages (`0xb407…231b`, `0xf285…6f61`, `0xe30a…4c48`).

- [ ] **Step 1: Fetch all module ABIs** for the three addresses using v2 endpoint; generate interface `.move` files with matching module names, named addresses (`escrow`, `floor`, `dex`), and `abort 0` bodies.
- [ ] **Step 2: Add package `Move.toml` files** with SupraFramework dependency (`rev = "dev"`), one per package address.
- [ ] **Step 3: Add manifest entries and verify**:

```bash
python3 scripts/check_interface_coverage.py --json | jq '.supwars'
```

Expected: `missing: []` for all three supWARs addresses (31 modules total).

- [ ] **Step 4: Update `SUPRA_ECOSYSTEM.md`** (mark supWARs present) and commit.

### Task 4: Complete Hoglet interfaces

**Files:**
- Modify: `hoglet/amm/`, `hoglet/dao/dao_router/`, `hoglet/dao/dao_factory/`, `hoglet/launcher/`
- Create: `hoglet/nft_wrapper/` (update active address), `hoglet/buffer/`, `hoglet/games/` (vrf manager, lottery/flash loan, raffle, wheel), possibly `hoglet/multisig/` if interfaces repo has it.
- Modify: `hoglet/README.md`, `scripts/protocol_addresses.json`, `SUPRA_ECOSYSTEM.md`.

**Interfaces:**
- Consumes: upstream repos `hoglet-DAO/amm_contracts`, `staking_contracts`, `hoglet_launcher`, `DAO_contracts`, `nft_wrapper`, `Buffer_contracts`, `Hoglet-games`, `POEL_contracts`, plus on-chain ABIs.
- Produces: full active coverage for the documented active addresses (including new games/buffer/nft wrapper).

- [ ] **Step 1: Add missing modules** listed in "Verified findings" to existing packages (AMM `amm_oracle_v2`, `liquidity_amounts`, `liquidity_math`, `sqrt_price_math`, `stake_fa_config`, `tick_bitmap`, `token_utils`, `validation`; router `dao_treasury`; launcher `asset_manager`, `launch_vault`, `math`, `migration`, `pool`; factory `herald`, `jubilee`) from upstream repos/ABI.
- [ ] **Step 2: Update NFT wrapper** from legacy `0x2926…8d56` to active `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b` (keep old folder/module documented as legacy).
- [ ] **Step 3: Add Buffer and Games packages** at their active addresses; include `flash_loan`, `lottery_ticket`, `no_loss_lottery`, `supra_raffle`, `supra_wheel`, `dvrf_manager`.
- [ ] **Step 4: Record legacy/unpublished discrepancy** for local `amm_zap` in `hoglet/README.md`; do not delete.
- [ ] **Step 5: Verify and commit**:

```bash
python3 scripts/check_interface_coverage.py --json | jq '.hoglet'
```

Expected: no missing modules across active addresses (dependency libraries can be listed as included/excluded explicitly).

### Task 5: Complete Atmos interfaces

**Files:**
- Modify: `atmos/aggregator/sources/*`, `atmos/liquidity_pool_and_launchpad/sources/*`
- Create: `atmos/README.md` with addresses/source links.
- Modify: `scripts/protocol_addresses.json`, `SUPRA_ECOSYSTEM.md`.

- [ ] **Step 1: Check `AtmosExchange/atmos_swap_interface` latest** and copy missing modules; fill gaps from on-chain ABI if repo outdated (4 aggregator modules + 12 swap/launchpad modules from findings).
- [ ] **Step 2: Verify** `python3 scripts/check_interface_coverage.py --json | jq '.atmos'` → no missing modules for `0x35be…d4a8` and `0xa4a4…2234`.
- [ ] **Step 3: Update docs/tracker and commit.**

### Task 6: Complete Dexlyn interfaces

**Files:**
- Modify: `dexlyn/clmm/DexlynClmm/sources/*`, `dexlyn/swap/sources/*`
- Create: `dexlyn/perps/` from `DexlynLabs/dexlyn_perp_contracts`, `dexlyn/bridge/` from `bridge-repo` (if Move sources exist), `dexlyn/products/` from `dexlyn_products_interface`; note SupraNS relationship.
- Modify: `dexlyn/README.md`, manifest, tracker.

- [ ] **Step 1: Add missing mainnet modules** to CLMM (9) and Swap (9) from ABI/repos; document local modules not on mainnet (`clmm_router`, `position_nft`, etc.) as older/other-version.
- [ ] **Step 2: Inspect and extract Dexlyn product repos** (`dexlyn_perp_contracts`, `dexlyn_products_interface`, `bridge-repo`) that contain Move interfaces; add addresses to manifest when found.
- [ ] **Step 3: Verify** coverage checker reports no missing modules for the three known addresses and any added product addresses.
- [ ] **Step 4: Update tracker and commit.**

### Task 7: Reconcile Solido interfaces

**Files:**
- Modify: `solido/cdp/`, `solido/flow/`, `solido/vault/`, add `solido/README.md`
- Modify: manifest, tracker.

- [ ] **Step 1: Add Grow `vault_core` at `0x9176…3637`** (Cash/Grow package) from on-chain ABI/upstream docs; reconcile local `cash_flow::flow` (declared at `0x9176` but absent on-chain) against docs: Flow = `0x8184…f53c::vault_core` (`stSUPRA`), Grow = `0x9176…3637::vault_core` (`bCASH`).
- [ ] **Step 2: Check `Solido-Money/safv-core`, `SOLID`, `veSOLID` repos** for extra published interfaces not in local repo; add only if they have Supra mainnet addresses/modules.
- [ ] **Step 3: Verify** coverage for both addresses reports no missing modules; update tracker and commit.

### Task 8: Add Supralend interfaces

**Files:**
- Create: `supralend/Move.toml`, `supralend/sources/{res,pool,config,points,rewards,log_exp_math,fixed_point64}.move`, `supralend/README.md`
- Modify: manifest, tracker.

- [ ] **Step 1: Fetch ABIs** for mainnet `0x34a7…9439`, generate interfaces with package address `supralend`; record docs URL and testnet address in README.
- [ ] **Step 2: Verify** `python3 scripts/check_interface_coverage.py --json | jq '.supralend'` → 7/7 modules present.
- [ ] **Step 3: Update tracker and commit.**

### Task 9: Add HypeMarket interfaces

**Files:**
- Create: `hypemarket/core/Move.toml` + 11 modules, `hypemarket/helper/Move.toml` + `boost_vault.move`, `market_helper.move`, `hypemarket/README.md`
- Modify: manifest, tracker.

- [ ] **Step 1: Extract ABIs** for `0xbe08…2da8` and `0x6006…6151`; cross-check documented entry/view signatures in `hypemarket-protocol-docs/developers/bot-trading-guide`.
- [ ] **Step 2: Verify** both addresses 13/13 modules present via coverage checker.
- [ ] **Step 3: Update tracker and commit.**

### Task 10: Add LeoEx interfaces

**Files:**
- Create: `leoex/Move.toml`, `leoex/sources/{LEO,ido,otc,core,repo,leoex,PRELEO,leobond,leomarket}.move`, `leoex/README.md`
- Modify: manifest, tracker.

- [ ] **Step 1: Extract ABIs** for `0x83e6…4a12`; note no official docs/repo found, SupraTools reference only, mark reconstructed interface.
- [ ] **Step 2: Verify** 9/9 modules present via coverage checker.
- [ ] **Step 3: Update tracker and commit.**

### Task 11: Resolve unconfirmed protocols (Crystara, Pump It, SupraNS, AI Garden, TradePort, SupRage, Evo, Citadel/CommonFund, EVM protocols)

**Files:**
- Create: `crystara/` if `Crystara-Markets` repos contain Move contracts; otherwise no folder.
- Create: `evm/toonswap/contracts.json` + ABIs if doing EVM scope (optional, after Move tasks).
- Modify: `SUPRA_ECOSYSTEM.md` with final statuses (`has Move contracts / EVM only / off-chain only / dead / no public contracts`).

- [ ] **Step 1: Crystara** — inspect `https://github.com/Crystara-Markets` repos (`BlindBoxMarketplaceV1`, `Crystara_Airdrop`, `Crystara-0x4IndexerViewModule`, `supra-multiwallet`); extract Move interfaces to `crystara/` if present, add manifest entry.
- [ ] **Step 2: Pump It / SupraNS / AI Garden / TradePort** — inspect site bundles/known repos for package addresses; run RPC module lookup; add interfaces only for confirmed Move packages (Pump It launchpad, SupraNS naming modules, AI Garden NFTs if public), otherwise mark no-contract/API-only.
- [ ] **Step 3: SupRage / Evo / Citadel** — document findings: SupRage likely off-chain aggregator (verify docs API references); Evo domain parked, no package found (mark inactive/dead unless recovered); Citadel covered by `citadel_vault` module in core POEL task; CommonFund off-chain.
- [ ] **Step 4: EVM (optional)** — ToonSwap contracts repo/Solidity addresses from docs; add ABIs/address notes under `evm/toonswap/` if EVM scope is wanted. Verify Deri V4 only if a SupraEVM deployment exists; otherwise mark EVM/outside Move scope.
- [ ] **Step 5: Update `SUPRA_ECOSYSTEM.md`** with final contract-presence matrix and commit.

### Task 12: Final coverage verification

**Files:**
- Modify: `SUPRA_ECOSYSTEM.md` (final table + remaining known gaps)
- Selectively stage/commit new protocol folders, scripts, docs.

- [ ] **Step 1: Run full audit**:

```bash
python3 scripts/check_interface_coverage.py --json > /tmp/opencode/supra-coverage.json
jq '[to_entries[] | {protocol: .key, missing: (.value | map(.missing | length) | add)}]' /tmp/opencode/supra-coverage.json
```

Expected: all present protocols show `missing: 0`; unconfirmed/off-chain protocols are explicitly listed in tracker with reason.

- [ ] **Step 2: Check git diff**; ensure no existing module was deleted and licenses/attribution/READMEs are present.
- [ ] **Step 3: Commit** final state with `git add` on each protocol folder + tracker/scripts.

---

## Execution Handoff

Plan complete and saved to `docs/superpowers/plans/2026-12-16-supra-contract-interfaces.md`. Please review the plan. Which execution approach would you prefer?

- **Subagent-driven** — a fresh subagent implements each task (one protocol or core package per task) and a fresh reviewer checks it before the next one starts. Good fit here because extraction tasks are independent and large.
- **Native** — I implement the tasks one by one in this session, starting with Task 1–3 (audit helper + core gaps + supWARs), then the rest.

I recommend **Subagent-driven** because each protocol folder is independent and the per-protocol checks are simple gates; it also avoids one long context carrying all ABIs.
