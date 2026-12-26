/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::clmm_math`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::clmm_math {

    public fun amount0_delta(arg0: u128, arg1: u128, arg2: u128, arg3: bool): u256 {
        abort 0
    }

    public fun amount1_delta(arg0: u128, arg1: u128, arg2: u128, arg3: bool): u256 {
        abort 0
    }

    public fun amounts_for_liquidity(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: bool): (u64, u64) {
        abort 0
    }

    public fun compute_swap_step(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: u64, arg5: bool): (u128, u64, u64, u64) {
        abort 0
    }

    public fun liquidity_for_amount0(arg0: u128, arg1: u128, arg2: u64): u128 {
        abort 0
    }

    public fun liquidity_for_amount1(arg0: u128, arg1: u128, arg2: u64): u128 {
        abort 0
    }

    public fun liquidity_for_amounts(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: u64): u128 {
        abort 0
    }

    public fun next_sqrt_price_from_input(arg0: u128, arg1: u128, arg2: u64, arg3: bool): u128 {
        abort 0
    }

    public fun next_sqrt_price_from_output(arg0: u128, arg1: u128, arg2: u64, arg3: bool): u128 {
        abort 0
    }

    public fun to_u64(arg0: u256): u64 {
        abort 0
    }

}
