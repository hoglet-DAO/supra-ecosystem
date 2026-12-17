/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::fixedpoint64`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::fixedpoint64 {

    struct UQ64x64 has copy, drop, store {
        v: u128,
    }

    public fun compare(arg0: &razor_libs::fixedpoint64::UQ64x64, arg1: &razor_libs::fixedpoint64::UQ64x64): (u8) {
        abort 0
    }

    public fun decode(arg0: razor_libs::fixedpoint64::UQ64x64): (u64) {
        abort 0
    }

    public fun div(arg0: razor_libs::fixedpoint64::UQ64x64, arg1: u64): (razor_libs::fixedpoint64::UQ64x64) {
        abort 0
    }

    public fun encode(arg0: u64): (razor_libs::fixedpoint64::UQ64x64) {
        abort 0
    }

    public fun fraction(arg0: u64, arg1: u64): (razor_libs::fixedpoint64::UQ64x64) {
        abort 0
    }

    public fun gt(arg0: razor_libs::fixedpoint64::UQ64x64, arg1: razor_libs::fixedpoint64::UQ64x64): (bool) {
        abort 0
    }

    public fun gte(arg0: razor_libs::fixedpoint64::UQ64x64, arg1: razor_libs::fixedpoint64::UQ64x64): (bool) {
        abort 0
    }

    public fun is_zero(arg0: &razor_libs::fixedpoint64::UQ64x64): (bool) {
        abort 0
    }

    public fun lt(arg0: razor_libs::fixedpoint64::UQ64x64, arg1: razor_libs::fixedpoint64::UQ64x64): (bool) {
        abort 0
    }

    public fun lte(arg0: razor_libs::fixedpoint64::UQ64x64, arg1: razor_libs::fixedpoint64::UQ64x64): (bool) {
        abort 0
    }

    public fun mul(arg0: razor_libs::fixedpoint64::UQ64x64, arg1: u64): (razor_libs::fixedpoint64::UQ64x64) {
        abort 0
    }

    public fun to_u128(arg0: razor_libs::fixedpoint64::UQ64x64): (u128) {
        abort 0
    }

}
