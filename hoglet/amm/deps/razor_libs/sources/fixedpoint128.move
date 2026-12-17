/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::fixedpoint128`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::fixedpoint128 {

    struct UQ128x128 has copy, drop, store {
        v: u256,
    }

    public fun Q128(): (u256) {
        abort 0
    }

    public fun compare(arg0: &razor_libs::fixedpoint128::UQ128x128, arg1: &razor_libs::fixedpoint128::UQ128x128): (u8) {
        abort 0
    }

    public fun decode(arg0: razor_libs::fixedpoint128::UQ128x128): (u128) {
        abort 0
    }

    public fun div(arg0: razor_libs::fixedpoint128::UQ128x128, arg1: u128): (razor_libs::fixedpoint128::UQ128x128) {
        abort 0
    }

    public fun encode(arg0: u128): (razor_libs::fixedpoint128::UQ128x128) {
        abort 0
    }

    public fun fraction(arg0: u128, arg1: u128): (razor_libs::fixedpoint128::UQ128x128) {
        abort 0
    }

    public fun is_zero(arg0: &razor_libs::fixedpoint128::UQ128x128): (bool) {
        abort 0
    }

    public fun mul(arg0: razor_libs::fixedpoint128::UQ128x128, arg1: u128): (razor_libs::fixedpoint128::UQ128x128) {
        abort 0
    }

    public fun to_u256(arg0: razor_libs::fixedpoint128::UQ128x128): (u256) {
        abort 0
    }

}
