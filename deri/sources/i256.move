/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::i256`.
/// Signatures only (not original source); all function bodies abort.
module deri::i256 {

    struct I256 has copy, drop, store {
        bits: u256,
    }

    public fun abs(
        arg0: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun abs_u256(
        arg0: deri::i256::I256
    ): u256 {
        abort 0
    }

    public fun add(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun and(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun as_u256(
        arg0: deri::i256::I256
    ): u256 {
        abort 0
    }

    public fun cmp(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): u8 {
        abort 0
    }

    public fun div(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun eq(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun from(
        arg0: u256
    ): deri::i256::I256 {
        abort 0
    }

    public fun from_uncheck(
        arg0: u256
    ): deri::i256::I256 {
        abort 0
    }

    public fun gt(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun gte(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun is_greater_than_zero(
        arg0: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun is_neg(
        arg0: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun is_zero(
        arg0: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun lower_128_bits(
        arg0: u256
    ): u256 {
        abort 0
    }

    public fun lt(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun lte(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): bool {
        abort 0
    }

    public fun max(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun min(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun mul(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun neg(
        arg0: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun neg_from(
        arg0: u256
    ): deri::i256::I256 {
        abort 0
    }

    public fun or(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun overflowing_add(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): (deri::i256::I256, bool) {
        abort 0
    }

    public fun overflowing_sub(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): (deri::i256::I256, bool) {
        abort 0
    }

    public fun pow(
        arg0: deri::i256::I256,
        arg1: u64
    ): deri::i256::I256 {
        abort 0
    }

    public fun rescale(
        arg0: deri::i256::I256,
        arg1: u8,
        arg2: u8
    ): deri::i256::I256 {
        abort 0
    }

    public fun sign(
        arg0: deri::i256::I256
    ): u8 {
        abort 0
    }

    public fun string_to_u256(
        arg0: supra_framework::string::String
    ): u256 {
        abort 0
    }

    public fun sub(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun to_string(
        arg0: deri::i256::I256
    ): supra_framework::string::String {
        abort 0
    }

    public fun u256_to_string(
        arg0: u256
    ): supra_framework::string::String {
        abort 0
    }

    public fun wrapping_add(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun wrapping_sub(
        arg0: deri::i256::I256,
        arg1: deri::i256::I256
    ): deri::i256::I256 {
        abort 0
    }

    public fun zero(
    ): deri::i256::I256 {
        abort 0
    }
}
