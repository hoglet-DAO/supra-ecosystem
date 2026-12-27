/// Interface derived from the project testnet source for `hoglet_intents_core::twap`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::twap {

    struct TwapProgress has drop, store {
        twap_hash: vector<u8>,
        parts_filled: u16,
        next_valid_time: u64,
    }

    struct TwapRegistry has key {
        /// maker -> (nonce -> TwapProgress)
        plans: supra_framework::table::Table<address, supra_framework::table::Table<u64, TwapProgress>>,
    }

    public entry fun settle_twap_part_direct(solver: &signer, maker: address, recipient: address, token_in: address, token_out: address, amount_per_part: u64, min_out_per_part: u64, total_parts: u16, interval_secs: u64, start_time: u64, deadline: u64, nonce: u64, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool, maker_pubkey: vector<u8>, maker_signature: vector<u8>, amount_out_provided: u64) {
        abort 0
    }

    public entry fun settle_twap_part_single(solver: &signer, maker: address, recipient: address, token_in: address, token_out: address, amount_per_part: u64, min_out_per_part: u64, total_parts: u16, interval_secs: u64, start_time: u64, deadline: u64, nonce: u64, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool, maker_pubkey: vector<u8>, maker_signature: vector<u8>, dex_ids: vector<u8>, pools: vector<address>, token_outs: vector<address>) {
        abort 0
    }

    #[view]
    public fun get_twap_progress(maker: address, nonce: u64): (u16, u64) {
        abort 0
    }

    #[view]
    public fun preview_twap_bcs(maker: address, recipient: address, token_in: address, token_out: address, amount_per_part: u64, min_out_per_part: u64, total_parts: u16, interval_secs: u64, start_time: u64, deadline: u64, nonce: u64, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool): vector<u8> {
        abort 0
    }

}
