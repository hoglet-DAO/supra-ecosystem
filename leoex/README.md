# LeoEx

Closed-source Move interfaces reconstructed from the mainnet ABIs of the LeoEx
package. Signatures and structs only; all function bodies `abort 0`. Not
original source.

No official docs or Move source repository was found. The package is only
documented by third parties: SupraTools
(https://supratools.app/move-dex/leoex/) and the SupraScan ABI tab for the
address. The interfaces were extracted from the on-chain ABI at
`GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module}`
(2026-12-16).

## Package

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `leoex/` | `leoex` | `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12` | 9: `LEO`, `ido`, `otc`, `core`, `repo`, `leoex`, `PRELEO`, `leobond`, `leomarket` |

## Protocol addresses

- Mainnet package: `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12`

## Docs

- No official docs or repo found.
- Third-party: https://supratools.app/move-dex/leoex/ ·
  https://suprascan.io/address/0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12

## Extraction notes

- `LEO` and `PRELEO` are FA/metadata-only modules: one struct each, no exposed
  functions.
- `leoex` and `otc` expose the swap/OTC entry points (including high-arity
  generic `arb`/`arb_route2` routes); `core` holds the escrow, fee, index and
  history views; `ido` the launchpad; `repo` the repo/loan deals; `leomarket`
  the LEO market; `leobond` mints LEO bonds.
- Cross-package types keep their on-chain addresses (e.g. Atmos
  `0xa4a4a311…2234::liquidity_pool::Pool`); `0x1::` framework types use
  `supra_framework::`.
- Uses wrapped tokens and constant-product pools (per SupraTools); RBB Gateway
  indexes LeoEx pools and confirms the wrapper behaviour.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.leoex'
```

Expected: `onchain_count: 9`, `local_count: 9`, `missing: []`, `extra: []`.
