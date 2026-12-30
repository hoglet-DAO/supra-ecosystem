/// Interface derived from the project mainnet source for `hoglet_intents_xchain::xchain_payload`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_payload {

    struct FillSlice has copy, drop, store {
        lease_id: u64,
        order_key: vector<u8>,
        token_out: address,
        amount_out: u256,
        recipient: address,
        evm_solver: address,
        deadline: u64,
        fill_amount_in: u64,
    }

    public fun lease_id(fill: &FillSlice): u64 {
        abort 0
    }

    public fun order_key(fill: &FillSlice): vector<u8> {
        abort 0
    }

    public fun token_out(fill: &FillSlice): address {
        abort 0
    }

    public fun amount_out(fill: &FillSlice): u256 {
        abort 0
    }

    public fun recipient(fill: &FillSlice): address {
        abort 0
    }

    public fun evm_solver(fill: &FillSlice): address {
        abort 0
    }

    public fun deadline(fill: &FillSlice): u64 {
        abort 0
    }

    public fun fill_amount_in(fill: &FillSlice): u64 {
        abort 0
    }

    public fun validate_topics_policy(topics: &vector<vector<u8>>, allowed_recorders: &vector<address>, expected_hypernova_chain_id: u64) {
        abort 0
    }

    public fun decode_payload(event_data: &vector<u8>): FillSlice {
        abort 0
    }

}
