/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::tickmath`.
/// Signatures only; all function bodies abort. Not original upstream source.
module razor_libs::tickmath {

    public fun MAX_TICK(): (razor_libs::i256::I256) {
        abort 0
    }

    public fun MIN_TICK(): (razor_libs::i256::I256) {
        abort 0
    }

    public fun get_sqrt_ratio_at_tick(arg0: razor_libs::i256::I256): (u256) {
        abort 0
    }

    public fun get_tick_at_sqrt_ratio(arg0: u256): (razor_libs::i256::I256) {
        abort 0
    }

    public fun max_sqrt_ratio(): (u256) {
        abort 0
    }

    public fun min_sqrt_ratio(): (u256) {
        abort 0
    }

}
