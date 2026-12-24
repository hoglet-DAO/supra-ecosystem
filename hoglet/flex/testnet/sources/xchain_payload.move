/// Interface extracted from Supra testnet ABI for `0x75a0796a35ccfd2870308cef335f50da39466b5223264b6bbf7bdaec1e65d60c::xchain_payload`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain_flex::xchain_payload {

    struct FillSlice has copy, drop, store {
        order_key: vector<u8>,
        solver_source: address,
        token_out: address,
        amount_out: u256,
        recipient: address,
        evm_solver: address,
        deadline: u64,
        fill_amount_in: u64,
    }

    public fun amount_out(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): u256 {
        abort 0
    }

    public fun deadline(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): u64 {
        abort 0
    }

    public fun decode_payload(
        arg0: &vector<u8>
    ): hoglet_intents_xchain_flex::xchain_payload::FillSlice {
        abort 0
    }

    public fun evm_solver(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): address {
        abort 0
    }

    public fun fill_amount_in(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): u64 {
        abort 0
    }

    public fun order_key(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): vector<u8> {
        abort 0
    }

    public fun recipient(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): address {
        abort 0
    }

    public fun solver_source(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): address {
        abort 0
    }

    public fun token_out(
        arg0: &hoglet_intents_xchain_flex::xchain_payload::FillSlice
    ): address {
        abort 0
    }

    public fun validate_topics(
        arg0: &vector<vector<u8>>,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public fun word_to_address32(
        arg0: vector<u8>
    ): address {
        abort 0
    }

    public fun word_to_evm_address(
        arg0: vector<u8>
    ): address {
        abort 0
    }

    public fun word_to_u256_be(
        arg0: vector<u8>
    ): u256 {
        abort 0
    }

    public fun word_to_u64_be(
        arg0: vector<u8>
    ): u64 {
        abort 0
    }

}
