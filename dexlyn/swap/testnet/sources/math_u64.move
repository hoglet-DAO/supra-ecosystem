/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::math_u64`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::math_u64 {

    public fun add_check(
        arg0: u64,
        arg1: u64
    ): bool {
        abort 0
    }

    public fun carry_add(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): (u64, u64) {
        abort 0
    }

    public fun overflowing_add(
        arg0: u64,
        arg1: u64
    ): (u64, bool) {
        abort 0
    }

    public fun overflowing_mul(
        arg0: u64,
        arg1: u64
    ): (u64, bool) {
        abort 0
    }

    public fun overflowing_sub(
        arg0: u64,
        arg1: u64
    ): (u64, bool) {
        abort 0
    }

    public fun wrapping_add(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun wrapping_mul(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun wrapping_sub(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

}
