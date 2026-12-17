/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::i256`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::i256 {

    struct I256 has copy, drop, store {
        bits: u256,
    }

    public fun abs(arg0: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun add(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun and(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun as_u256(arg0: razor_libs::i256::I256): (u256) {
        abort 0
    }

    public fun as_u64(arg0: razor_libs::i256::I256): (u64) {
        abort 0
    }

    public fun bits(arg0: razor_libs::i256::I256): (u256) {
        abort 0
    }

    public fun compare(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (u8) {
        abort 0
    }

    public fun div(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun eq(): (u8) {
        abort 0
    }

    public fun flip(arg0: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun from(arg0: u256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun from_raw(arg0: u256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun gt(): (u8) {
        abort 0
    }

    public fun is_neg(arg0: razor_libs::i256::I256): (bool) {
        abort 0
    }

    public fun is_positive(arg0: razor_libs::i256::I256): (bool) {
        abort 0
    }

    public fun is_zero(arg0: razor_libs::i256::I256): (bool) {
        abort 0
    }

    public fun lt(): (u8) {
        abort 0
    }

    public fun max(): (razor_libs::i256::I256) {
        abort 0
    }

    public fun mod(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun mul(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun neg_from(arg0: u256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun one(): (razor_libs::i256::I256) {
        abort 0
    }

    public fun or(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun shl(arg0: razor_libs::i256::I256, arg1: u8): (razor_libs::i256::I256) {
        abort 0
    }

    public fun shr(arg0: razor_libs::i256::I256, arg1: u8): (razor_libs::i256::I256) {
        abort 0
    }

    public fun sub(arg0: razor_libs::i256::I256, arg1: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun truncate_to_u8(arg0: razor_libs::i256::I256): (u8) {
        abort 0
    }

    public fun zero(): (razor_libs::i256::I256) {
        abort 0
    }

}
