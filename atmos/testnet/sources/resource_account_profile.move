/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::resource_account_profile`.
/// Signatures only; all function bodies abort.
module atmos::resource_account_profile {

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
