# SupraNova / HyperNova (EVM side)

Solidity side of SupraNova, Supra's cross-chain bridge between Ethereum and
SupraMVM. This folder is reference documentation only; it is outside the Move
coverage manifest (`scripts/protocol_addresses.json`) and the coverage checker.

## One source of truth per layer

- **SupraMVM (Move):** `supra/POEL/mainnet/` (`sources/supranova/`) and
  `supra/hypernova/mainnet/` (`hypernova_core`). Do not copy them here; the
  upstream public source is older.
- **EVM (Solidity):** this folder.

## Status: upstream is outdated

Public upstream: https://github.com/Entropy-Foundation/supranova-contracts
(`master`, commit `8955c7a`, 2026-09-09).

Its README states that the contracts are **outdated** and do not represent the
latest SupraNova contracts; the latest source is not public yet. The deployed
contracts are also **not verified on Etherscan** (checked 2026-12-22), so no
authoritative ABI is published. Do not use this folder as the current
integration ABI.

## Contents

| Path | What it is |
|---|---|
| `interfaces/upstream/` | The 7 Solidity interfaces from the upstream repo, kept as historical reference only |
| `CURRENT_ABI.md` | The current integration surface documented by Supra, with selectors verified against deployed bytecode |
| `addresses.json` | Mainnet proxy/implementation addresses and the Move-side pointer |
| `LICENSE.TXT` | Upstream BUSL-1.1 license, preserved |

Not included: the full upstream contracts (this is an interface inventory),
`WrappedTokenFactory` / `WrappedToken` interfaces (not published upstream), and
a complete current ABI (it does not exist publicly).

## Docs

- https://docs.supra.com/supranova
- https://docs.supra.com/supranova/reference/contract-addresses
- https://docs.supra.com/supranova/token-bridge/smart-contract-integration
- https://docs.supra.com/supranova/resources/release-notes
