/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::managed_delegate_account`.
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
