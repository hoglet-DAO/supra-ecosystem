/// Interface derived from the project mainnet source for `hoglet_intents_core::nonces`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::nonces {

    struct FillProgress has drop, store {
        intent_hash: vector<u8>,
        filled_amount: u64,
    }

    struct NonceRegistry has key {
        words: supra_framework::table::Table<address, supra_framework::table::Table<u64, u256>>,
        filled_amounts: supra_framework::table::Table<address, supra_framework::table::Table<u64, FillProgress>>,
    }

    public(friend) fun consume_nonce(maker: address, nonce: u64) {
        abort 0
    }

    public fun assert_nonce_available(maker: address, nonce: u64) {
        abort 0
    }

    public(friend) fun bind_active_hash( maker: address, nonce: u64, hash: vector<u8>, ) {
        abort 0
    }

    public(friend) fun clear_active_hash(maker: address, nonce: u64) {
        abort 0
    }

    public(friend) fun record_fill( maker: address, nonce: u64, intent_hash: vector<u8>, total_amount_in: u64, fill_amount_in: u64, min_fill_bps: u16, ): u64 {
        abort 0
    }

    public entry fun cancel_nonce(maker: &signer, nonce: u64) {
        abort 0
    }

    public entry fun cancel_nonces(maker: &signer, nonces: vector<u64>) {
        abort 0
    }

    #[view]
    public fun is_nonce_used(maker: address, nonce: u64): bool {
        abort 0
    }

    #[view]
    public fun filled_amount_of(maker: address, nonce: u64): u64 {
        abort 0
    }

    #[view]
    public fun get_fill_progress(maker: address, nonce: u64): (vector<u8>, u64) {
        abort 0
    }

}
