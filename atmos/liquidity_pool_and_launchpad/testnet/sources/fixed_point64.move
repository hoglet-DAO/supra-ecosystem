/// Partial interface extracted from the Supra testnet ABI for
/// `0x89df73212d2a1fba8a3e12a8f2c554937d025687ba90eb4b3fa2deb3a85a7b58::fixed_point64`.
/// Only the type referenced by the Atmos interfaces is declared here.
module fixed_point64::fixed_point64 {
    struct FixedPoint64 has copy, drop, store {
        v: u128,
    }
}
