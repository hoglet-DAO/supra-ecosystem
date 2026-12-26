/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::i128`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::i128 {

    struct I128 has copy, drop, store {
        bits: u128,
    }

    public fun abs_u128(arg0: hellotrade::i128::I128): u128 {
        abort 0
    }

    public fun add(arg0: hellotrade::i128::I128, arg1: hellotrade::i128::I128): hellotrade::i128::I128 {
        abort 0
    }

    public fun bits(arg0: hellotrade::i128::I128): u128 {
        abort 0
    }

    public fun from(arg0: u128): hellotrade::i128::I128 {
        abort 0
    }

    public fun is_neg(arg0: hellotrade::i128::I128): bool {
        abort 0
    }

    public fun neg(arg0: hellotrade::i128::I128): hellotrade::i128::I128 {
        abort 0
    }

    public fun neg_from(arg0: u128): hellotrade::i128::I128 {
        abort 0
    }

    public fun sub(arg0: hellotrade::i128::I128, arg1: hellotrade::i128::I128): hellotrade::i128::I128 {
        abort 0
    }

    public fun zero(): hellotrade::i128::I128 {
        abort 0
    }

}
