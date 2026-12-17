# Hoglet Games

Interfaces extracted from the Supra mainnet ABI of the Hoglet games packages.
Packages are kept separate because each is deployed at its own named package
address.

| Package | Active mainnet address | Modules |
|---|---|---|
| `vrf_manager/` | `0x9b7f4fa1b080d2e7d58a25e42e462535f13d7d72884153726e47148dac9da246` (`game_addr`) | `dvrf_manager` |
| `no_loss_lottery/` | `0xcc92c44b2cb8b79acc6d5e7e47761b130095f20432340cc529d8ed6d10613fc0` (`no_loss_lottery`) | `flash_loan`, `lottery_ticket`, `no_loss_lottery` |
| `raffle/` | `0x6cd510b1f4cf2000024fad523a820aa65504ff3fefe7d9a4b0d812557ccbe7c3` (`raffle`) | `supra_raffle` |
| `wheel/` | `0xc5892e55dd783a8cfba43c688d74adb459d78e1e238864b8009bade055427dcd` (`roulette_addr`) | `supra_wheel` |

- **Source vs. extracted:** mainnet-ABI-derived interfaces (structs and
  function signatures, `abort 0` bodies). Not original source.
- **Upstream/mainnet version skew:** the public upstream
  [`hoglet-DAO/Hoglet-games`](https://github.com/hoglet-DAO/Hoglet-games) source
  is older than the deployed bytecode. For example, mainnet exposes
  `no_loss_lottery::harvest_yield()` / `is_harvest_ready()` and
  `supra_wheel::refund_stalled_spin(u64)` / `get_pending_spin_count()`, which are
  absent upstream. The interfaces here follow the mainnet ABI.
- **Upstream-only / not included:** `rps/` and `zap_router_lottery/` are not at
  the verified active addresses listed above, so they are omitted from strict
  coverage.
- **License:** upstream repository has no LICENSE file; attribution to Hoglet
  DAO retained. No upstream implementation is redistributed here.
