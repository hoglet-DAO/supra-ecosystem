/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::managed_capability`.
/// Signatures only; all function bodies abort.
module dexlyn::managed_capability {

    public entry fun claim_capability_provider(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun claim_executor_cap<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_module(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun register_capability_provider_candidate(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_addresses_executor_candidate<T0>(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

}
