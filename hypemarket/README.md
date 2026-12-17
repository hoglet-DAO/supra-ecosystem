# HypeMarket

Closed-source Move interfaces reconstructed from the mainnet ABIs of the
HypeMarket Core and Helper packages. Signatures and structs only; all function
bodies `abort 0`. Not original source.

The HypeMarket bot trading guide documents the trading entry and view
functions; the ABI-extracted interfaces match those signatures. No published
Move source repository was found, so the interfaces were extracted from the
on-chain ABI at
`GET https://rpc-mainnet.supra.com/rpc/v2/accounts/{address}/modules/{module}`
(2026-12-16).

## Packages

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `core/` | `hypemarket_core` | `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8` (Core) | 11: `market`, `acl_manage`, `fee_handler`, `error_config`, `market_events`, `outcome_token`, `lslmsr_dynamic`, `market_factory`, `outcome_factory`, `alpha_curve_config`, `market_config_manager` |
| `helper/` | `hypemarket_helper` (also declares `hypemarket_core` for cross-package types) | `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151` (Helper) | 2: `boost_vault`, `market_helper` |

## Protocol addresses

- Mainnet Core: `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8`
- Mainnet Helper: `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151`

## Docs

- https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs
- https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs/developers/bot-trading-guide
- https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs/developers/technical-overview
- https://hypemarket-protocol.gitbook.io/hypemarket-protocol-docs/developers/smart-contracts
- https://github.com/HypeMarket-Protocol · https://beta.hypemarket.trade

## Extraction notes

- Documented `market` entry functions cross-checked against the ABI:
  `buy_with_coin<CoinType>(&signer, address, vector<u8>, vector<u64>, u64)`,
  `sell(&signer, address, vector<u8>, vector<u64>, u64)`,
  `redeem(&signer, address)` (the guide also notes `buy` for FA collateral).
- Documented views cross-checked: `market::calculate_purchase_cost`,
  `calculate_sale_return`, `get_prices`, `get_supplies`, `get_market_data`
  (returns `MarketData`), `market_config_manager::get_protocol_fee_bps`,
  `get_user_fee_bps`, and `market_helper::get_market_user_summary_batch`,
  `get_buy_price_impact_bps`, `get_sell_price_impact_bps`.
- Types use `supra_framework::` for `0x1::` framework modules; package-address
  types are mapped to the named addresses above.
- Toonies NFT (`0x172864…`) is an NFT collection, not a Move module package, so
  it is not included.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.hypemarket'
```

Expected: both addresses `missing: []` and `extra: []` (Core 11/11, Helper 2/2;
13/13 modules total).
