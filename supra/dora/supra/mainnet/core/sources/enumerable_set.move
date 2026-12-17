/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::enumerable_set`.
/// Signatures only; all function bodies abort.
module supra_oracle::enumerable_set {

    struct EnumerableSet<T0: copy + drop> has store {
        list: vector<T0>,
        map: supra_framework::table::Table<T0, u64>,
    }

    public fun clear<T0: copy + drop>(
        arg0: &mut supra_oracle::enumerable_set::EnumerableSet<T0>
    ) {
        abort 0
    }

    public fun contains<T0: copy + drop>(
        arg0: &supra_oracle::enumerable_set::EnumerableSet<T0>,
        arg1: T0
    ): bool {
        abort 0
    }

    public fun ennumerable_set_list<T0: copy + drop>(
        arg0: &supra_oracle::enumerable_set::EnumerableSet<T0>
    ): vector<T0> {
        abort 0
    }

    public fun length<T0: copy + drop>(
        arg0: &supra_oracle::enumerable_set::EnumerableSet<T0>
    ): u64 {
        abort 0
    }

    public fun new_set<T0: copy + drop>(): supra_oracle::enumerable_set::EnumerableSet<T0> {
        abort 0
    }

    public fun pop_value<T0: copy + drop>(
        arg0: &mut supra_oracle::enumerable_set::EnumerableSet<T0>,
        arg1: T0
    ) {
        abort 0
    }

    public fun pop_value_bulk<T0: copy + drop>(
        arg0: &mut supra_oracle::enumerable_set::EnumerableSet<T0>,
        arg1: vector<T0>
    ): vector<T0> {
        abort 0
    }

    public fun push_value<T0: copy + drop>(
        arg0: &mut supra_oracle::enumerable_set::EnumerableSet<T0>,
        arg1: T0
    ) {
        abort 0
    }

    public fun push_value_bulk<T0: copy + drop>(
        arg0: &mut supra_oracle::enumerable_set::EnumerableSet<T0>,
        arg1: vector<T0>
    ): vector<T0> {
        abort 0
    }

}
