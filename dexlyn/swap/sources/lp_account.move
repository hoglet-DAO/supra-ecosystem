/// Interface extracted from Supra mainnet ABI for `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8::lp_account`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::lp_account {

    struct CapabilityStorage has key {
        signer_cap: supra_framework::account::SignerCapability,
    }

    public entry fun initialize_lp_account(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public fun retrieve_signer_cap(
        arg0: &signer
    ): supra_framework::account::SignerCapability {
        abort 0
    }
}
