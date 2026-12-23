/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::coin_helper`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::coin_helper {

    public fun assert_is_coin<T0>() {
        abort 0
    }

    public fun compare<T0, T1>(): supra_framework::comparator::Result {
        abort 0
    }

    public fun generate_lp_name_and_symbol<T0, T1, T2>(): (std::string::String, std::string::String) {
        abort 0
    }

    #[view]
    public fun is_sorted<T0, T1>(): bool {
        abort 0
    }

    #[view]
    public fun supply<T0>(): u128 {
        abort 0
    }

}
