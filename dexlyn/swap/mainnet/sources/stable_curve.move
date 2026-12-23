/// Interface extracted from Supra mainnet ABI for `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8::stable_curve`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::stable_curve {

    public fun coin_in(
        arg0: u128,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: u128
    ): u128 {
        abort 0
    }

    public fun coin_out(
        arg0: u128,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: u128
    ): u128 {
        abort 0
    }

    public fun lp_value(
        arg0: u128,
        arg1: u64,
        arg2: u128,
        arg3: u64
    ): u256 {
        abort 0
    }
}
