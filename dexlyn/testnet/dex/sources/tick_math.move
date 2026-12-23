/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::tick_math`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::tick_math {

    public fun get_sqrt_price_at_tick(
        arg0: dexlyn_swap::i64::I64
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_tick_at_sqrt_price(
        arg0: u128
    ): dexlyn_swap::i64::I64 {
        abort 0
    }

    public fun is_valid_index(
        arg0: dexlyn_swap::i64::I64,
        arg1: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun max_sqrt_price(): u128 {
        abort 0
    }

    #[view]
    public fun max_tick(): dexlyn_swap::i64::I64 {
        abort 0
    }

    #[view]
    public fun min_sqrt_price(): u128 {
        abort 0
    }

    #[view]
    public fun min_tick(): dexlyn_swap::i64::I64 {
        abort 0
    }

    #[view]
    public fun tick_bound(): u64 {
        abort 0
    }

}
