/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::enumerable_map_ring`.
/// Signatures only; all function bodies abort.
module supra_oracle::enumerable_map_ring {

    struct EnumerableMapRing<T0: copy + drop, T1: copy + drop + store> has store {
        list: vector<T0>,
        map: supra_framework::table::Table<T0, supra_oracle::enumerable_map_ring::Tuple<T1>>,
        pointer: u64,
        window_size: u64,
    }

    struct KeyValue<T0: copy + drop, T1: copy + drop + store> has copy, drop, store {
        key: T0,
        value: T1,
    }

    struct Tuple<T0: copy + drop + store> has copy, drop, store {
        position: u64,
        value: T0,
    }

    public fun add_value<T0: copy + drop, T1: copy + drop + store>(
        arg0: &mut supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>,
        arg1: T0,
        arg2: T1
    ) {
        abort 0
    }

    public fun add_value_bulk<T0: copy + drop, T1: copy + drop + store>(
        arg0: &mut supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>,
        arg1: vector<T0>,
        arg2: vector<T1>
    ) {
        abort 0
    }

    public fun clear<T0: copy + drop, T1: copy + drop + store>(
        arg0: &mut supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>
    ) {
        abort 0
    }

    public fun contains<T0: copy + drop, T1: copy + drop + store>(
        arg0: &supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>,
        arg1: T0
    ): bool {
        abort 0
    }

    public fun ennumerable_map_ring_list<T0: copy + drop, T1: copy + drop + store>(
        arg0: &supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>
    ): vector<T0> {
        abort 0
    }

    public fun get_stale_value<T0: copy + drop, T1: copy + drop + store>(
        arg0: &supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>,
        arg1: T0,
        arg2: T1
    ): supra_oracle::enumerable_map_ring::KeyValue<T0, T1> {
        abort 0
    }

    public fun get_value<T0: copy + drop, T1: copy + drop + store>(
        arg0: &supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>,
        arg1: T0,
        arg2: T1
    ): T1 {
        abort 0
    }

    public fun length<T0: copy + drop, T1: copy + drop + store>(
        arg0: &supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>
    ): u64 {
        abort 0
    }

    public fun new_map<T0: copy + drop, T1: copy + drop + store>(
        arg0: u64
    ): supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1> {
        abort 0
    }

    public fun update_value<T0: copy + drop, T1: copy + drop + store>(
        arg0: &mut supra_oracle::enumerable_map_ring::EnumerableMapRing<T0, T1>,
        arg1: T0,
        arg2: T1
    ): supra_oracle::enumerable_map_ring::KeyValue<T0, T1> {
        abort 0
    }

}
