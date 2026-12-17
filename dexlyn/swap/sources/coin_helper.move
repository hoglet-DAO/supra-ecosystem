/// Interface extracted from Supra mainnet ABI for `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8::coin_helper`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::coin_helper {

    public fun assert_is_coin<T0>() {
        abort 0
    }

    public fun compare<T0, T1>(): supra_framework::comparator::Result {
        abort 0
    }

    public fun generate_lp_name_and_symbol<T0, T1, T2>(): (supra_framework::string::String, supra_framework::string::String) {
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
