/// Interface extracted from Supra mainnet ABI for `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7::resource_account`.
/// Signatures only; all function bodies abort.
module dexlyn_aggregator::resource_account {

    struct SignerCapabilityStore has key {
        signer_capability: supra_framework::account::SignerCapability,
    }

    #[view]
    public fun get_address(): address {
        abort 0
    }

    public(friend) fun get_signer(): signer {
        abort 0
    }
}
