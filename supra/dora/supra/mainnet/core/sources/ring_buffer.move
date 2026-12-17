/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::ring_buffer`.
/// Signatures only; all function bodies abort.
module supra_oracle::ring_buffer {

    struct RingBuffer<T0: copy + drop> has copy, drop, store {
        list: vector<T0>,
        pointer: u64,
        window_size: u64,
    }

    public fun clear<T0: copy + drop>(
        arg0: &mut supra_oracle::ring_buffer::RingBuffer<T0>
    ) {
        abort 0
    }

    public fun get_stale_value<T0: copy + drop>(
        arg0: &supra_oracle::ring_buffer::RingBuffer<T0>,
        arg1: T0
    ): T0 {
        abort 0
    }

    public fun get_value<T0: copy + drop>(
        arg0: &supra_oracle::ring_buffer::RingBuffer<T0>,
        arg1: T0
    ): T0 {
        abort 0
    }

    public fun length<T0: copy + drop>(
        arg0: &supra_oracle::ring_buffer::RingBuffer<T0>
    ): u64 {
        abort 0
    }

    public fun new<T0: copy + drop>(
        arg0: u64
    ): supra_oracle::ring_buffer::RingBuffer<T0> {
        abort 0
    }

    public fun push_value<T0: copy + drop>(
        arg0: &mut supra_oracle::ring_buffer::RingBuffer<T0>,
        arg1: T0
    ) {
        abort 0
    }

    public fun push_value_bulk<T0: copy + drop>(
        arg0: &mut supra_oracle::ring_buffer::RingBuffer<T0>,
        arg1: vector<T0>
    ) {
        abort 0
    }

    public fun ring_buffer_list<T0: copy + drop>(
        arg0: &supra_oracle::ring_buffer::RingBuffer<T0>
    ): vector<T0> {
        abort 0
    }

}
