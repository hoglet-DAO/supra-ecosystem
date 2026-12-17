# Solido Money interfaces

Move interface inventory for Solido Money (Flow, Cash, Grow, and SOLID
products) on Supra mainnet, verified against the Supra RPC on 2026-12-16.

Docs: https://solido-money.gitbook.io/solido · https://solido-money.gitbook.io/solido/information/contracts
Audits: https://solido-money.gitbook.io/solido/information/audit-reports
GitHub org: https://github.com/Solido-Money

## Products and mainnet packages

| Product | Folder / named address | Mainnet package | Modules |
|---|---|---|---|
| Flow (`$stSUPRA` LST) | `vault/` — `vault` (`solido_vault`) | `0x81846514536430ea934c7270f86cf5b067e2a2faef0e91379b4f284e91c7f53c` (Flow deployer) | 5/5: `vault_core`, `strategy_core`, `strategy_delegation`, `strategy_staking`, `strategy_validator` |
| Cash (`$CASH` debt token) + Grow (`$bCASH` yield token) | `cdp/` — `SOLIDO` (`solido_cdp`) | `0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637` (Cash/Grow deployer) | 9/9: `config`, `events`, `cdp_multi`, `positions`, `fa_adapter`, `vault_core` (Grow), `price_oracle`, `strategy_core`, `enhanced_price_oracle` |
| SOLID genesis airdrop | `airdrop/` — `PROTO` (`solido_airdrop`) | `0xdccd527fafcdb956a27b78b7b26bd754698f1363a18ccfe42339ed744eb6faf4` | 1/1: `airdrop` |

The two deployer addresses each host a module named `vault_core` with
different ABIs: Flow's `0x8184…f53c::vault_core::VaultShare` (`$stSUPRA`) is in
`vault/`, and Grow's `0x9176…3637::vault_core::VaultShare` (`$bCASH`) is in
`cdp/`. Cash's `$CASH` is `0x9176…3637::cdp_multi::CASH`.

Documented token/FA/resource addresses (not packages; from docs):

- Flow `$stSUPRA` FA metadata `0x98e458ccc04ee5a5de8d82857476f820a033bede08f7fbf033390cea937c6ec6`, resource account `0x12ec6237635b60e9418d8bff116bf074fa26c5e7466dc37b2d7aa988a4568a58`
- Cash `$CASH` FA metadata `0x4b28b64c9fa2e5a10f8fb57f1df741f40f58d1eafcfb6ae7c6cfbc68c83d32f7`, resource account `0x6611dd8351b93731f3c99eceabad72af7ddeb4935d05b0e02fd67840ca3fe87d`, liquidation reserve `0x09dace7157671909ee835471010b246c8c8299f17e971ea7ac39f5f4ea1c5d72`
- Grow `$bCASH` FA metadata `0xf0ab0c3c9ab3abf0596dee7713d453096b538a76bdf3b69b0bb271558b40ae52`, resource account `0xdd1f2e28bada47421c43d8a332d85576082e005bc2651bf4868fc8f1fc9f2c43`
- `$SOLID` FA metadata `0xaa925a2232144c11dfe855178e1d252a8d0d4f51f5572fc0ec34efa6333952ae` (used by local `cash_flow::flow`)

## Legacy / unpublished local module (kept, not deleted)

- `flow/` contains the local `cash_flow::flow` wrapper (`module cash_flow::flow`
  at `0x9176…3637`) plus `interfaces.move` stubs for Atmos and `cdp_multi`.
  `cash_flow::flow` is **not published on mainnet** — the coverage checker
  reports it as `extra: ["flow"]` for `0x9176…3637`. It is kept as a deprecated
  local integration script reference; see `flow/README.md`.
- Flow's actual on-chain modules are under `vault/` (named address
  `vault = 0x8184…f53c`), not `flow/`. The `flow/` folder name is historical.

## Upstream repo check (`Solido-Money` GitHub org)

Checked 2026-12-16 against mainnet RPC module lists:

| Repo (master commit) | Upstream address | Mainnet modules | Status |
|---|---|---|---|
| `safv-core` (`ff3ee3a`, 2026-01-07) | `vault = 0xdd702157900b3c7f64cf4e531d79687dc9ff8db2bf7baafbd98afb98f74c7ca6` | 0 | SAFV AutoVault framework (`vault::vault`, `vault::stSOLID`); docs describe it as an open framework, not a deployed mainnet package. Not added. Repo README states MIT License; no LICENSE file. |
| `SOLID` (`45c3385`, 2025-10-30) | `PROTO = 0xdccd527fafcdb956a27b78b7b26bd754698f1363a18ccfe42339ed744eb6faf4` (`merkle_supra`/`merkle_solid` airdrop) | 1 (`airdrop`) | Added under `airdrop/` from the deployed mainnet ABI. Upstream `token_solid` has no package address; `vesting_solid` tests only. |
| `SOLID` / `solid-genesis-airdrop` (`45c3385`, duplicate commit) | `PROTO = 0x6816233fc9f44ee3b8f7cfecb2afb1fd8a6eabeb28a9be877e465893afd99731` (`vesting_solid`) | 0 | Not published on mainnet (vesting/team allocation setup). Not added. |
| `veSOLID` (`4366a4b`, 2025-10-30) | `solidove = 0x8c23cf9daa985ea353d6a49bf29359fc25678f5529b7532774b45192cc193fbf` | 0 | `solidove::SOLID`, `solidove::vesting_escrow` not published at this address on mainnet. Not added. README states MIT License. |
| `DefiLlama-Adapters` | — | — | Off-chain adapter repo; no Move package. |

No LICENSE file exists in any of the checked repos; each README states
`MIT License` (kept as attribution). The airdrop deployed bytecode at
`0xdccd…6faf4` is an earlier/simpler version than current `SOLID` master
(mainnet has `claim`, `get_merkle_root`, `update_merkle_root`, etc.; master
splits claims into `claim_with_slashing` / `claim_with_vesting` /
`claim_for_vesolid_lock`). The local `airdrop/` is therefore an ABI-extracted
interface (`abort 0`) matching mainnet exactly, under the upstream `PROTO`
named address.

## Extraction notes

- Existing `cdp/` (8 modules) and `vault/` (5 modules) interfaces were already
  present; `cdp/sources/vault_core.move` (Grow) was added from the
  `/rpc/v2/accounts/0x9176…3637/modules/vault_core` ABI, preserving all 29
  structs and 71 exposed functions (including 32-generic `harvest_aggregator`).
- `airdrop/sources/airdrop.move` reconstructed from the
  `/rpc/v2/accounts/0xdccd…6faf4/modules/airdrop` ABI (8 structs, 16 functions).
- New code uses `supra_framework::` for `0x1::` framework types; no
  `aptos_framework::` references.
- Unused `vault` named address in `cdp/Move.toml` and `SOLIDO`/`ATMOS` in
  `flow/Move.toml` are pre-existing and kept.

## Verification

```bash
python3 scripts/check_interface_coverage.py | grep -A2 '^solido'
# solido  solido  flow  0x81846514536430ea934c7270f86cf5b067e2a2faef0e91379b4f284e91c7f53c  [5 on-chain / 5 local]
#   missing (0): -
#   extra (0): -
# solido  solido  cash_grow  0x9176f70f125199a3e3d5549ce795a8e906eed75901d535ded623802f15ae3637  [9 on-chain / 10 local]
#   missing (0): -
#   extra (1): flow
# solido  solido  airdrop  0xdccd527fafcdb956a27b78b7b26bd754698f1363a18ccfe42339ed744eb6faf4  [1 on-chain / 1 local]
#   missing (0): -
#   extra (0): -
```
