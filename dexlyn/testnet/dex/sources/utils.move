/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::utils`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::utils {

    #[view]
    public fun coin_to_fa_address<T0>(): address {
        abort 0
    }

    #[view]
    public fun compare_address(
        arg0: address,
        arg1: address
    ): supra_framework::comparator::Result {
        abort 0
    }

    #[view]
    public fun compare_coin<T0, T1>(): supra_framework::comparator::Result {
        abort 0
    }

    #[view]
    public fun str(
        arg0: u64
    ): std::string::String {
        abort 0
    }

}
