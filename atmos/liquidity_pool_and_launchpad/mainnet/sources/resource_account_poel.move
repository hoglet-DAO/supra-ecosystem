/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::resource_account_poel`.
/// Signatures only; all function bodies abort.
module atmos_swap::resource_account_poel {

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
