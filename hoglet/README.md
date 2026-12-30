# Hoglet contract interfaces

Hoglet (formerly Spikey) Supra mainnet Move interfaces.
Docs: https://docs.hoglet.xyz/docs · https://docs.hoglet.xyz/en/docs/developers/contracts

Upstream Hoglet implementations are source-available under restricted licenses
(see `LICENSE` files) or published without a license at all. This repository
therefore ships **mainnet-ABI-derived interface stubs** (structs and function
signatures with `abort 0` bodies) instead of copied implementations, with
attribution to Hoglet DAO. They are not the original source.

## Packages and addresses

| Local package | Active mainnet address | Source / type | Modules |
|---|---|---|---|
| `amm/` + `amm/deps/razor_libs/` | `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083` (`spike_amm`, `spike_staking`, `razor_libs`) | mainnet ABI interface stubs (AMM, staking config, RazorLibs math); no upstream implementation redistributed | 41 on-chain modules (incl. AMM, staking config, math libs) |
| `stake_fa/` | `0x3045…3083` (`spike_staking`) | existing interface + `stake_fa_config.move` from mainnet ABI | `stake_fa`, `stake_fa_config` |
| `launcher/` | core `0xd6a0e979c0a05fadc1e545e0a445beb4de2dd33405f985948e0ea4a2abd89885` (`hoglet_core`); HODL `0x88aea8365bb06baea79e29375b64b9684b033768ec45483ee23a506be66bbdd4` (`hoglet_hodl`) | existing interfaces + mainnet ABI stubs (`asset_manager`, `launch_vault`, `math`, `migration`, `pool`); upstream license retained for attribution in `LICENSE` | 7 core + 2 HODL |
| `dao/dao_factory/` | `0xe7ebc7fa1e5d6ce8a102780dd22577a5f8bc9cdb9de7c9fb250176b017f25fcd` (`dao_factory`) | existing interfaces + mainnet ABI stubs (`herald`, `jubilee`); upstream license retained for attribution in `LICENSE` | 14 |
| `dao/dao_router/` | `0x81d6612bb40d99e79fa99114a82953a3a19971b37b147ea269ce4a535288fbb8` (`dao_router`) | existing interfaces + `dao_treasury.move` extracted from mainnet ABI (`abort 0`) | 8 |
| `dao/dao_boost/`, `dao/dao_genesis/`, `dao/dao_libs/`, `dao/dao_scripts/`, `dao/dao_tax_router/`, `dao/dao_tokens/`, `dao/dao_views/` | per-package active addresses | existing interfaces | 14 total |
| `vault/` | `0x06dc465fc9c70df95df1e1c0b1fb44d72d70a2f0479dd8ee8158e79e8a6f171a` | existing interfaces | 3 |
| `nft_wrapper/active/` | `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b` | mainnet ABI interface stub; upstream has no LICENSE file | `nft_wrapper` |
| `nft_wrapper/legacy/` | `0x2926688850d36e736b1b80bdafaafffba51da5e8cac98d721380e70f0f568d56` | preserved legacy ABI stub; deprecated | `nft_wrapper` (legacy) |
| `buffer/` | `0xe085a5838d7b7bf7c49b0eb9f32bf9f372bd39ceb8ce4e19d20fc1a81b675e24` | mainnet ABI interface stub; upstream has no LICENSE file | `manager` |
| `games/vrf_manager/` | `0x9b7f4fa1b080d2e7d58a25e42e462535f13d7d72884153726e47148dac9da246` | mainnet ABI interface stub; upstream has no LICENSE file | `dvrf_manager` |
| `games/no_loss_lottery/` | `0xcc92c44b2cb8b79acc6d5e7e47761b130095f20432340cc529d8ed6d10613fc0` | mainnet ABI interface stub | `flash_loan`, `lottery_ticket`, `no_loss_lottery` |
| `games/raffle/` | `0x6cd510b1f4cf2000024fad523a820aa65504ff3fefe7d9a4b0d812557ccbe7c3` | mainnet ABI interface stub | `supra_raffle` |
| `games/wheel/` | `0xc5892e55dd783a8cfba43c688d74adb459d78e1e238864b8009bade055427dcd` | mainnet ABI interface stub | `supra_wheel` |
| `intents/{base,core,xchain}/{mainnet,testnet}/` | V4 split: `base` (`hoglet_intents`, 7 modules, address `0x8770…0d2f`), `core` (`hoglet_intents_core`, 11 modules), `xchain` (`hoglet_intents_xchain`, 9 modules); core/xchain fresh addresses pending (`_`; old V3 testnet addresses `0xc555…`/`0x74c1…`/`0xe6a9…` excluded) | interface stubs derived from project V4 source | `base` 7, `core` 11, `xchain` 9 |

`HOGL` named address `0x2ff2ca7683cde2e2d4acb53c3e1c52114b4f8a80a86bac2a065a6d487436ac1d`
is a token/named address with 0 on-chain modules, not a package.

## Legacy / unpublished discrepancies

- **`amm_zap` (`hoglet/amm/sources/zap.move`)**: present locally but **not
  published** at the active AMM address `0x3045…3083` on mainnet (and not in the
  upstream `amm_contracts` repo). Kept as legacy/unpublished; do not delete.
- **`nft_wrapper/legacy/`**: old address `0x2926…8d56` is superseded by active
  `0x819e…8051b`; kept documented as legacy.
- **Upstream-only modules not added:** Buffer `liquidity_buffer`; Games `rps`
  and `zap_router_lottery` (not at the verified active addresses). See
  `buffer/README.md` and `games/README.md`.
- **Coverage-check note:** `amm/deps/razor_libs` is a separate subpackage sharing
  the AMM package address, so mainnet math/library modules (`base64`, `bit`,
  `fullmath`, `tickmath`, etc.) are mapped to `0x3045…3083` without rewriting
  upstream module declarations.

## Verification

```bash
python3 scripts/check_interface_coverage.py --json | jq '.hoglet'
```

Expected: `missing: []` for every active address; only `amm_zap` is listed under
`extra` (legacy/unpublished).

## New-folder READMEs

See `buffer/README.md`, `games/README.md`, `nft_wrapper/README.md`,
`intents/README.md`, and `amm/deps/razor_libs/README.md` for per-folder source
repo, license, upstream-vs-extracted provenance, and address notes.
