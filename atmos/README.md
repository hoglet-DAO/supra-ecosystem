# Atmos Protocol

Interfaces for the Atmos smart router/aggregator and the Atmos Swap liquidity
pool + launchpad packages on Supra mainnet.

## Packages

| Folder | Named address | Mainnet package | Modules |
|---|---|---|---|
| `aggregator/` | `atmos_aggregator` | `0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8` (Aggregator) | 5: `atmos_agg_swap`, `atmos_multi_send`, `atmos_swap_aggregator`, `cash_stake_wrapper`, `resource_account_agg` |
| `liquidity_pool_and_launchpad/` | `atmos_swap` | `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234` (Swap / Launchpad) | 16: `atmos_entry`, `atmos_entry_coin`, `atmos_pump`, `coin_utils`, `dispatchable_fa_store`, `fixed_point64`, `liquidity_pool`, `log_exp_math`, `lp_factory`, `math_helper`, `poel_reward_manager`, `resource_account`, `resource_account_poel`, `reward_accumulator`, `stable_math`, `weighted_math` |

## Sources

- Upstream interface repo: https://github.com/AtmosExchange/atmos_swap_interface
  (branch `main`, last commit `3268d7c58f120b184581a8e4134c986d726d840c`,
  2025-11-19; no `LICENSE` file in the repository).
- Docs: https://knowledge.atmos.ag/ · https://atmos.ag
- GitHub org: https://github.com/AtmosExchange

## Extraction notes

- The upstream repo only contains 5 modules (`atmos_agg_swap`, `atmos_entry_coin`,
  `atmos_entry`, `atmos_pump`, `liquidity_pool`) and no longer matches the full
  mainnet ABI. The existing upstream files were kept, with missing public /
  entry / view functions and structs appended from the mainnet ABI
  (`GET /rpc/v2/accounts/{address}/modules/{module}`).
- The other 16 modules (4 aggregator + 12 swap/launchpad) were extracted from
  mainnet ABI as closed-source interface declarations: signatures and structs
  only, all function bodies `abort 0`. They are not original source.
- Types use `supra_framework::` for framework types (`0x1::...` in the ABI);
  no `aptos_framework::` references.
- Function visibility follows the ABI (`public`, `public(friend)`, private
  `entry`), and view functions are marked `#[view]`.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.atmos'
```

Expected: `missing: []` and `extra: []` for both addresses (5/5 and 16/16
modules).
