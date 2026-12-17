/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::i128`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::i128 {

    struct I128 has copy, drop, store {
        bits: u128,
    }

    public fun abs(
        arg0: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun abs_u128(
        arg0: dexlyn_tokenomics::i128::I128
    ): u128 {
        abort 0
    }

    public fun add(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun and(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun as_u128(
        arg0: dexlyn_tokenomics::i128::I128
    ): u128 {
        abort 0
    }

    public fun cmp(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): u8 {
        abort 0
    }

    public fun div(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun eq(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): bool {
        abort 0
    }

    public fun from(
        arg0: u128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun gt(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): bool {
        abort 0
    }

    public fun gte(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): bool {
        abort 0
    }

    public fun is_neg(
        arg0: dexlyn_tokenomics::i128::I128
    ): bool {
        abort 0
    }

    public fun lt(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): bool {
        abort 0
    }

    public fun lte(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): bool {
        abort 0
    }

    public fun mul(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun neg(
        arg0: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun neg_from(
        arg0: u128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun or(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun overflowing_add(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): (dexlyn_tokenomics::i128::I128, bool) {
        abort 0
    }

    public fun overflowing_sub(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): (dexlyn_tokenomics::i128::I128, bool) {
        abort 0
    }

    public fun shl(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: u8
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun shr(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: u8
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun sign(
        arg0: dexlyn_tokenomics::i128::I128
    ): u8 {
        abort 0
    }

    public fun sub(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun wrapping_add(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun wrapping_sub(
        arg0: dexlyn_tokenomics::i128::I128,
        arg1: dexlyn_tokenomics::i128::I128
    ): dexlyn_tokenomics::i128::I128 {
        abort 0
    }

    public fun zero(): dexlyn_tokenomics::i128::I128 {
        abort 0
    }
}
