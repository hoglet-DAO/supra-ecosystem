/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::tick_math`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::tick_math {

    public fun get_sqrt_price_at_tick(arg0: hellotrade::i32::I32): u128 {
        abort 0
    }

    public fun get_tick_at_sqrt_price(arg0: u128): hellotrade::i32::I32 {
        abort 0
    }

    public fun max_sqrt_price(): u128 {
        abort 0
    }

    public fun max_tick(): hellotrade::i32::I32 {
        abort 0
    }

    public fun min_sqrt_price(): u128 {
        abort 0
    }

    public fun min_tick(): hellotrade::i32::I32 {
        abort 0
    }

}
