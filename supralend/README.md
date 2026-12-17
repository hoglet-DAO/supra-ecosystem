# Supralend

Closed-source Move interfaces reconstructed from the mainnet ABIs of the
Supralend Core package. Signatures and structs only; all function bodies
`abort 0`. Not original source.

No published Move source repository was found: the only GitHub organization
repo is `Supralend/supra-agent-kit` (TypeScript). The interfaces were extracted
from the on-chain ABI at `GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module}`
(2026-12-16).

## Package

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `supralend/` | `supralend` | `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439` (Core) | 7: `res`, `pool`, `config`, `points`, `rewards`, `log_exp_math`, `fixed_point64` |

## Protocol addresses

- Mainnet Core: `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439`
- Testnet Core: `0x048d8e86f3610ca2ad4d79011ae1ddc848923156a06972a769f2e990ceb7e989`

## Docs

- https://supralend.gitbook.io/supralend
- Contract addresses: https://supralend.gitbook.io/supralend/products/money-market/contract-addresses

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.supralend'
```

Expected: `onchain_count: 7`, `local_count: 7`, `missing: []`, `extra: []`.
