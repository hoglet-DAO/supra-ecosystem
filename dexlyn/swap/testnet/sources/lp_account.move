/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::lp_account`.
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
