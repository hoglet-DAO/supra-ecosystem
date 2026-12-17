# Hoglet NFT Wrapper

- **Active package (`active/`):** interface extracted from the mainnet ABI at
  `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b`
  (`hoglet_wrap_v1_to_da`), module `nft_wrapper` (structs and signatures only,
  `abort 0`; not original source).
- **Legacy package (`legacy/`):** existing ABI interface stub preserved
  unchanged at old address
  `0x2926688850d36e736b1b80bdafaafffba51da5e8cac98d721380e70f0f568d56`
  (`hoglet_wrap_v1_to_da`). Kept for historical reference; do not deploy new
  integrations against it.
- **Source vs. extracted:** both packages are extracted interface signatures
  only (`abort 0` bodies).
- **License:** upstream `nft_wrapper` repo has no LICENSE file; attribution to
  Hoglet DAO retained. No upstream implementation is redistributed here.
