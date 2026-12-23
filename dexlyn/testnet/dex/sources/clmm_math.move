/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::clmm_math`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::clmm_math {

    #[view]
    public fun compute_swap_step(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: u64,
        arg4: u64,
        arg5: bool,
        arg6: bool
    ): (u64, u64, u128, u64) {
        abort 0
    }

    #[view]
    public fun fee_rate_denominator(): u64 {
        abort 0
    }

    public fun get_amount_by_liquidity(
        arg0: dexlyn_swap::i64::I64,
        arg1: dexlyn_swap::i64::I64,
        arg2: dexlyn_swap::i64::I64,
        arg3: u128,
        arg4: u128,
        arg5: bool
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_delta_a(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: bool
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_delta_b(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: bool
    ): u64 {
        abort 0
    }

    public fun get_delta_down_from_output(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: bool
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    #[view]
    public fun get_delta_down_from_output_v2(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: bool
    ): u256 {
        abort 0
    }

    public fun get_delta_up_from_input(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: bool
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    #[view]
    public fun get_delta_up_from_input_v2(
        arg0: u128,
        arg1: u128,
        arg2: u128,
        arg3: bool
    ): u256 {
        abort 0
    }

    #[view]
    public fun get_liquidity_from_a(
        arg0: u128,
        arg1: u128,
        arg2: u64,
        arg3: bool
    ): u128 {
        abort 0
    }

    public fun get_liquidity_from_amount(
        arg0: dexlyn_swap::i64::I64,
        arg1: dexlyn_swap::i64::I64,
        arg2: dexlyn_swap::i64::I64,
        arg3: u128,
        arg4: u64,
        arg5: bool
    ): (u128, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_liquidity_from_b(
        arg0: u128,
        arg1: u128,
        arg2: u64,
        arg3: bool
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_next_sqrt_price_a_up(
        arg0: u128,
        arg1: u128,
        arg2: u64,
        arg3: bool
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_next_sqrt_price_b_down(
        arg0: u128,
        arg1: u128,
        arg2: u64,
        arg3: bool
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_next_sqrt_price_from_input(
        arg0: u128,
        arg1: u128,
        arg2: u64,
        arg3: bool
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_next_sqrt_price_from_output(
        arg0: u128,
        arg1: u128,
        arg2: u64,
        arg3: bool
    ): u128 {
        abort 0
    }

}
