# Hoglet NFT Wrapper

- **Active package (`active/`):** upstream source copied from
  [`hoglet-DAO/nft_wrapper`](https://github.com/hoglet-DAO/nft_wrapper).
  Address `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b`
  (`hoglet_wrap_v1_to_da`), module `nft_wrapper`.
- **Legacy package (`legacy/`):** existing ABI interface stub preserved
  unchanged at old address
  `0x2926688850d36e736b1b80bdafaafffba51da5e8cac98d721380e70f0f568d56`
  (`hoglet_wrap_v1_to_da`). Kept for historical reference; do not deploy new
  integrations against it.
- **Source vs. extracted:** active is upstream source; legacy is extracted
  interface signatures only (`abort 0` bodies).
- **License:** upstream `nft_wrapper` repo has no LICENSE file; source-available
  Hoglet DAO code, attribution retained.
