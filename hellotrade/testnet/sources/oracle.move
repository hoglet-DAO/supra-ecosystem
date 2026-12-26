/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::oracle`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::oracle {

    struct CardinalityIncreased has drop, store {
        pool: address,
        from: u64,
        to: u64,
    }

    struct Observation has copy, drop, store {
        timestamp: u64,
        tick_cumulative: hellotrade::i128::I128,
        seconds_per_liquidity: u256,
    }

    struct Oracle has key {
        observations: vector<hellotrade::oracle::Observation>,
        index: u64,
        cardinality: u64,
        cardinality_next: u64,
    }

    public fun exists_at(arg0: address): bool {
        abort 0
    }

    public entry fun increase_cardinality(arg0: address, arg1: u64) {
        abort 0
    }

    public fun info(arg0: address): (u64, u64, u64, u64) {
        abort 0
    }

    public(friend) fun initialize(arg0: &signer, arg1: u64) {
        abort 0
    }

    public fun mean_tick(arg0: address, arg1: u64, arg2: hellotrade::i32::I32, arg3: u128, arg4: u64): hellotrade::i32::I32 {
        abort 0
    }

    public fun observe(arg0: address, arg1: u64, arg2: hellotrade::i32::I32, arg3: u128, arg4: vector<u64>): (vector<hellotrade::i128::I128>, vector<u256>) {
        abort 0
    }

    public(friend) fun write(arg0: &signer, arg1: address, arg2: u64, arg3: hellotrade::i32::I32, arg4: u128) {
        abort 0
    }

}
