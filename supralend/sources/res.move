/// Interface extracted from Supra mainnet ABI for `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439::res`.
/// Signatures only (not original source); all function bodies abort.
module supralend::res {

    struct SignerCap has key {
        signer_cap: supra_framework::account::SignerCapability,
    }

    public(friend) fun get_signer(
        arg0: address
    ): signer {
        abort 0
    }

    public entry fun initialize_once(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun register_coin<T0>(
        arg0: address
    ) {
        abort 0
    }
}
