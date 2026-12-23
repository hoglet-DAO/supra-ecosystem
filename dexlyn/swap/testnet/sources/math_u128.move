/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::math_u128`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::math_u128 {

    public fun add_check(
        arg0: u128,
        arg1: u128
    ): bool {
        abort 0
    }

    public fun checked_div_round(
        arg0: u128,
        arg1: u128,
        arg2: bool
    ): u128 {
        abort 0
    }

    public fun from_lo_hi(
        arg0: u64,
        arg1: u64
    ): u128 {
        abort 0
    }

    public fun full_mul(
        arg0: u128,
        arg1: u128
    ): (u128, u128) {
        abort 0
    }

    public fun hi(
        arg0: u128
    ): u64 {
        abort 0
    }

    public fun hi_u128(
        arg0: u128
    ): u128 {
        abort 0
    }

    public fun lo(
        arg0: u128
    ): u64 {
        abort 0
    }

    public fun lo_u128(
        arg0: u128
    ): u128 {
        abort 0
    }

    public fun max(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

    public fun min(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

    public fun overflowing_add(
        arg0: u128,
        arg1: u128
    ): (u128, bool) {
        abort 0
    }

    public fun overflowing_mul(
        arg0: u128,
        arg1: u128
    ): (u128, bool) {
        abort 0
    }

    public fun overflowing_sub(
        arg0: u128,
        arg1: u128
    ): (u128, bool) {
        abort 0
    }

    public fun wrapping_add(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

    public fun wrapping_mul(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

    public fun wrapping_sub(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

}
