/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::full_math_u128`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::full_math_u128 {

    public fun full_mul(
        arg0: u128,
        arg1: u128
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun full_mul_v2(
        arg0: u128,
        arg1: u128
    ): u256 {
        abort 0
    }

    public fun mul_div_ceil(
        arg0: u128,
        arg1: u128,
        arg2: u128
    ): u128 {
        abort 0
    }

    public fun mul_div_floor(
        arg0: u128,
        arg1: u128,
        arg2: u128
    ): u128 {
        abort 0
    }

    public fun mul_div_round(
        arg0: u128,
        arg1: u128,
        arg2: u128
    ): u128 {
        abort 0
    }

    public fun mul_shl(
        arg0: u128,
        arg1: u128,
        arg2: u8
    ): u128 {
        abort 0
    }

    public fun mul_shr(
        arg0: u128,
        arg1: u128,
        arg2: u8
    ): u128 {
        abort 0
    }

}
