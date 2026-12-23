/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::u256`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::u256 {

    struct U256 has copy, drop, store {
        n0: u64,
        n1: u64,
        n2: u64,
        n3: u64,
    }

    public fun add(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun as_u128(
        arg0: dexlyn_swap::u256::U256
    ): u128 {
        abort 0
    }

    public fun as_u64(
        arg0: dexlyn_swap::u256::U256
    ): u64 {
        abort 0
    }

    public fun checked_as_u128(
        arg0: dexlyn_swap::u256::U256
    ): (u128, bool) {
        abort 0
    }

    public fun checked_as_u64(
        arg0: dexlyn_swap::u256::U256
    ): (u64, bool) {
        abort 0
    }

    public fun checked_div_round(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256,
        arg2: bool
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun checked_shlw(
        arg0: dexlyn_swap::u256::U256
    ): (dexlyn_swap::u256::U256, bool) {
        abort 0
    }

    public fun cmp(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): u8 {
        abort 0
    }

    public fun div(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun div_mod(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): (dexlyn_swap::u256::U256, dexlyn_swap::u256::U256) {
        abort 0
    }

    public fun eq(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): bool {
        abort 0
    }

    public fun from(
        arg0: u128
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun get(
        arg0: &dexlyn_swap::u256::U256,
        arg1: u8
    ): u64 {
        abort 0
    }

    public fun gt(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): bool {
        abort 0
    }

    public fun gte(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): bool {
        abort 0
    }

    public fun hi_u128(
        arg0: dexlyn_swap::u256::U256
    ): u128 {
        abort 0
    }

    public fun lo_u128(
        arg0: dexlyn_swap::u256::U256
    ): u128 {
        abort 0
    }

    public fun lt(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): bool {
        abort 0
    }

    public fun lte(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): bool {
        abort 0
    }

    public fun mul(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun new(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun shl(
        arg0: dexlyn_swap::u256::U256,
        arg1: u8
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun shlw(
        arg0: dexlyn_swap::u256::U256
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun shr(
        arg0: dexlyn_swap::u256::U256,
        arg1: u8
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun shrw(
        arg0: dexlyn_swap::u256::U256
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun sub(
        arg0: dexlyn_swap::u256::U256,
        arg1: dexlyn_swap::u256::U256
    ): dexlyn_swap::u256::U256 {
        abort 0
    }

    public fun zero(): dexlyn_swap::u256::U256 {
        abort 0
    }

}
