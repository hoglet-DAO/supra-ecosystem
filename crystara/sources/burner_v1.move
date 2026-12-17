/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::burner_v1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::burner_v1 {

    struct BurnAddressInitialized has drop, store {
        burnAddress: address,
    }
}
