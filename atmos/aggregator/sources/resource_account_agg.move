/// Interface extracted from Supra mainnet ABI for `0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8::resource_account_agg`.
/// Signatures only; all function bodies abort.
module atmos_aggregator::resource_account_agg {

    struct SignerCapabilityStore has key {
        signer_capability: supra_framework::account::SignerCapability,
    }

    #[view]
    public(friend) fun get_address(): address {
        abort 0
    }

    public(friend) fun get_signer(): signer {
        abort 0
    }
}
