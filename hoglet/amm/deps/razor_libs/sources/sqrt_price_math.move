/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::sqrt_price_math`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::sqrt_price_math {

    public fun get_amount0_delta(arg0: u256, arg1: u256, arg2: u256, arg3: bool): (u256) {
        abort 0
    }

    public fun get_amount0_delta_signed(arg0: u256, arg1: u256, arg2: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun get_amount1_delta(arg0: u256, arg1: u256, arg2: u256, arg3: bool): (u256) {
        abort 0
    }

    public fun get_amount1_delta_signed(arg0: u256, arg1: u256, arg2: razor_libs::i256::I256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun get_next_sqrt_price_from_amount0_rounding_up(arg0: u256, arg1: u256, arg2: u256, arg3: bool): (u256) {
        abort 0
    }

    public fun get_next_sqrt_price_from_amount1_rounding_down(arg0: u256, arg1: u256, arg2: u256, arg3: bool): (u256) {
        abort 0
    }

    public fun get_next_sqrt_price_from_input(arg0: u256, arg1: u256, arg2: u256, arg3: bool): (u256) {
        abort 0
    }

    public fun get_next_sqrt_price_from_output(arg0: u256, arg1: u256, arg2: u256, arg3: bool): (u256) {
        abort 0
    }

}
