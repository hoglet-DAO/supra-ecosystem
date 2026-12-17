/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::tick_bitmap`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::tick_bitmap {

    struct State has copy, drop, store {
        bits: u256,
    }

    public fun flip_tick(arg0: supra_framework::simple_map::SimpleMap<razor_libs::i256::I256, razor_libs::tick_bitmap::State>, arg1: razor_libs::i256::I256, arg2: razor_libs::i256::I256) {
        abort 0
    }

    public fun get_state_bits(arg0: &razor_libs::tick_bitmap::State): (u256) {
        abort 0
    }

    public fun next_initialized_tick_within_one_word(arg0: supra_framework::simple_map::SimpleMap<razor_libs::i256::I256, razor_libs::tick_bitmap::State>, arg1: razor_libs::i256::I256, arg2: razor_libs::i256::I256, arg3: bool): (razor_libs::i256::I256, bool) {
        abort 0
    }

    public fun position(arg0: razor_libs::i256::I256): (razor_libs::i256::I256, u8) {
        abort 0
    }

}
