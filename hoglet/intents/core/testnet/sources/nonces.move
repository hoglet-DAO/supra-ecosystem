/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::nonces`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::nonces {

    struct FillProgress has drop, store {
        intent_hash: vector<u8>,
        filled_amount: u64,
    }

    struct NonceRegistry has key {
        words: supra_framework::table::Table<address, supra_framework::table::Table<u64, u256>>,
        filled_amounts: supra_framework::table::Table<address, supra_framework::table::Table<u64, hoglet_intents::nonces::FillProgress>>,
    }

    public fun assert_nonce_available(arg0: address, arg1: u64) {
        abort 0
    }

    public(friend) fun bind_active_hash(arg0: address, arg1: u64, arg2: vector<u8>) {
        abort 0
    }

    public entry fun cancel_nonce(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun cancel_nonces(arg0: &signer, arg1: vector<u64>) {
        abort 0
    }

    public(friend) fun clear_active_hash(arg0: address, arg1: u64) {
        abort 0
    }

    public(friend) fun consume_nonce(arg0: address, arg1: u64) {
        abort 0
    }

    #[view]
    public fun filled_amount_of(arg0: address, arg1: u64): u64 {
        abort 0
    }

    #[view]
    public fun get_fill_progress(arg0: address, arg1: u64): (vector<u8>, u64) {
        abort 0
    }

    #[view]
    public fun is_nonce_used(arg0: address, arg1: u64): bool {
        abort 0
    }

    public(friend) fun record_fill(arg0: address, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: u16): u64 {
        abort 0
    }

}
