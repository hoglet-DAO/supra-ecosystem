# RazorLibs (Hoglet AMM math dependencies)

- **On-chain package address:** `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083`
  (same address as the Hoglet AMM/staking package; modules are published as
  `0x3045…3083::<module>`, e.g. `math`, `tickmath`, `fullmath`).
- **Address in manifest:** `razor_libs` named address in `Move.toml`.
- **Source vs. extracted:** interface extracted from the mainnet ABI (structs
  and function signatures, `abort 0` bodies); not original source.
- **License:** the upstream `hoglet-DAO/razor_libs` repository has no LICENSE
  file. The Hoglet AMM's MIT notice (`../LICENSE`, Razor Labs) covers the AMM
  contracts only and is **not** applied to RazorLibs. Attribution to Hoglet DAO /
  Razor Labs retained; no upstream implementation is redistributed here.
