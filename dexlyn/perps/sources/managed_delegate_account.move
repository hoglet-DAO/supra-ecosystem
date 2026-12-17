/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::managed_delegate_account`.
/// Signatures only; all function bodies abort.
module dexlyn::managed_delegate_account {

    public entry fun deposit<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun initialize_module(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun register<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun unregister<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun withdraw<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
