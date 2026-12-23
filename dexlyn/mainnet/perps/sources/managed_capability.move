/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::managed_capability`.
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
