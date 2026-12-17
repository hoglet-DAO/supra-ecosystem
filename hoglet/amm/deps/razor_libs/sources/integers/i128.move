/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::i128`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::i128 {

    struct I128 has copy, drop, store {
        bits: u128,
    }

    public fun abs(arg0: razor_libs::i128::I128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun add(arg0: razor_libs::i128::I128, arg1: razor_libs::i128::I128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun as_u128(arg0: razor_libs::i128::I128): (u128) {
        abort 0
    }

    public fun compare(arg0: razor_libs::i128::I128, arg1: razor_libs::i128::I128): (u8) {
        abort 0
    }

    public fun div(arg0: razor_libs::i128::I128, arg1: razor_libs::i128::I128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun eq(): (u8) {
        abort 0
    }

    public fun from(arg0: u128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun gt(): (u8) {
        abort 0
    }

    public fun is_neg(arg0: razor_libs::i128::I128): (bool) {
        abort 0
    }

    public fun is_zero(arg0: razor_libs::i128::I128): (bool) {
        abort 0
    }

    public fun lt(): (u8) {
        abort 0
    }

    public fun mul(arg0: razor_libs::i128::I128, arg1: razor_libs::i128::I128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun neg(arg0: razor_libs::i128::I128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun neg_from(arg0: u128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun sub(arg0: razor_libs::i128::I128, arg1: razor_libs::i128::I128): (razor_libs::i128::I128) {
        abort 0
    }

    public fun zero(): (razor_libs::i128::I128) {
        abort 0
    }

}
