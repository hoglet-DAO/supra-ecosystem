/// Interface derived from the project mainnet source for `hoglet_intents_core::settlement`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::settlement {

    struct IntentFillReceipt {
        intent_hash: vector<u8>,
        solver: address,
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        fill_amount_in: u64,
        remaining_amount_in: u64,
        required_min_out: u64,
        integrator_fee_bps: u64,
        integrator_recipient: address,
        unwrap_supra_out: bool,
        mode: u8,
    }

    public fun open_intent_fill(solver: &signer, intent: hoglet_intents::types::Intent, maker_pubkey: vector<u8>, maker_signature: vector<u8>, fill_amount_in: u64): (supra_framework::fungible_asset::FungibleAsset, IntentFillReceipt) {
        abort 0
    }

    public(friend) fun open_intent_fill_with_mode( solver: &signer, intent: hoglet_intents::types::Intent, maker_pubkey: vector<u8>, maker_signature: vector<u8>, fill_amount_in: u64, mode: u8, ): (supra_framework::fungible_asset::FungibleAsset, IntentFillReceipt) {
        abort 0
    }

    public(friend) fun open_limit_order_fill( solver: &signer, intent: hoglet_intents::types::Intent, fa_in: supra_framework::fungible_asset::FungibleAsset, fill_amount_in: u64, remaining_after: u64, intent_hash: vector<u8>, ): (supra_framework::fungible_asset::FungibleAsset, IntentFillReceipt) {
        abort 0
    }

    public(friend) fun assert_valid_limit_order_intent(intent: &hoglet_intents::types::Intent, now_secs: u64) {
        abort 0
    }

    public fun close_intent_fill(fa_out: supra_framework::fungible_asset::FungibleAsset, receipt: IntentFillReceipt) {
        abort 0
    }

    public entry fun settle_intent_direct(solver: &signer, maker: address, recipient: address, token_in: address, token_out: address, amount_in: u64, start_amount_out: u64, min_amount_out: u64, nonce: u64, start_time: u64, deadline: u64, min_fill_bps: u16, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool, maker_pubkey: vector<u8>, maker_signature: vector<u8>, fill_amount_in: u64, amount_out_provided: u64) {
        abort 0
    }

    public entry fun settle_intent_single(solver: &signer, maker: address, recipient: address, token_in: address, token_out: address, amount_in: u64, start_amount_out: u64, min_amount_out: u64, nonce: u64, start_time: u64, deadline: u64, min_fill_bps: u16, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool, maker_pubkey: vector<u8>, maker_signature: vector<u8>, fill_amount_in: u64, dex_ids: vector<u8>, pools: vector<address>, token_outs: vector<address>) {
        abort 0
    }

    public entry fun settle_intent_split(solver: &signer, maker: address, recipient: address, token_in: address, token_out: address, amount_in: u64, start_amount_out: u64, min_amount_out: u64, nonce: u64, start_time: u64, deadline: u64, min_fill_bps: u16, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool, maker_pubkey: vector<u8>, maker_signature: vector<u8>, fill_amount_in: u64, split_amounts: vector<u64>, dex_ids: vector<vector<u8>>, pools: vector<vector<address>>, token_outs: vector<vector<address>>) {
        abort 0
    }

    public entry fun settle_hog_match(solver: &signer, a_maker: address, a_recipient: address, a_token_in: address, a_token_out: address, a_amount_in: u64, a_start_amount_out: u64, a_min_amount_out: u64, a_nonce: u64, a_start_time: u64, a_deadline: u64, a_min_fill_bps: u16, a_integrator_fee_bps: u64, a_integrator_recipient: address, a_unwrap_supra_out: bool, a_pubkey: vector<u8>, a_signature: vector<u8>, a_fill_in: u64, b_maker: address, b_recipient: address, b_token_in: address, b_token_out: address, b_amount_in: u64, b_start_amount_out: u64, b_min_amount_out: u64, b_nonce: u64, b_start_time: u64, b_deadline: u64, b_min_fill_bps: u16, b_integrator_fee_bps: u64, b_integrator_recipient: address, b_unwrap_supra_out: bool, b_pubkey: vector<u8>, b_signature: vector<u8>, b_fill_in: u64) {
        abort 0
    }

    #[view]
    public fun preview_intent_bcs(maker: address, recipient: address, token_in: address, token_out: address, amount_in: u64, start_amount_out: u64, min_amount_out: u64, nonce: u64, start_time: u64, deadline: u64, min_fill_bps: u16, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool): vector<u8> {
        abort 0
    }

}
