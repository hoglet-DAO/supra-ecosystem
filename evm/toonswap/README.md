# ToonSwap (SupraEVM)

ToonSwap is an AMM/farm/IDO deployed on **SupraEVM** (Solidity contracts), not
Supra Move. This folder is reference documentation only; it is outside the Move
coverage manifest (`scripts/protocol_addresses.json`) and coverage checker.

## Addresses

From the official docs
(https://toonswaps-organization.gitbook.io/toonswap/support/smart-contracts),
which also documents MetaMask connectivity to SupraEVM mainnet:

| Contract (docs name) | Address | Upstream source |
|---|---|---|
| ToonToken | `0x12605027AF4A482BE2799dD8F38F095Aa093CCC4` | `contracts/token/ToonToken.sol` |
| xToon | `0xd021178dF92542185942FaE6b4266CC6092a00e7` | `contracts/token/xTOON.sol` (`ToonStakingToken`) |
| ToonswapFactory | `0xE71205b53e2D48d8972b2e259028D83e24AE2a6B` | `contracts/swap/Factory.sol` |
| ToonswapRouter | `0x7481313e8A71437B67d9Dd03ae38c5aB1531E0Ae` | `contracts/swap/Router.sol` |
| Oracle | `0x118B64646381defA7D1E97B3e1636185eE8d22cA` | `contracts/farm/Oracle.sol` |
| SyrupBar | `0x07b8eDF68941e39e78325B7830F9b53D9c8e018a` | `contracts/farm/SyrupBar.sol` |
| MasterChef | `0x882A0f0BCe7b703DfE06D142A69f4920EB954465` | `contracts/farm/MasterChef.sol` |
| IDO | `0x5Df67354Cca11C235c2FDc7559572dd1dE53ca69` | `contracts/IDO.sol` |

Machine-readable list: `evm/toonswap/contracts.json`.

## Source repository

- https://github.com/ToonswapSupra/toonswap-contracts
  (`main`, commit `41be4aab4330c5d9a8273c612da9433cccb8c53b`, 2026-09-30)
- Solidity `pragma` versions vary from `>=0.5.16` to `0.6.12`.
- The upstream repo ships Solidity sources only (no build artifacts or ABI
  JSON). No Solidity compiler (`solc`/`forge`) is installed in this repo's
  environment, so ABIs were not generated; compile the listed source files or
  read verified ABIs from SupraEVM explorer when needed.
- No license file observed in the upstream repo.

## Docs

- https://toonswaps-organization.gitbook.io/toonswap
- https://toonswaps-organization.gitbook.io/toonswap/support/smart-contracts
- https://toonswaps-organization.gitbook.io/toonswap/support/how-to-connect-metamask-to-supraevm
