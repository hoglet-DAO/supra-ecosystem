/// Interface derived from the project mainnet source for `hoglet_intents_core::settlement_modes`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::settlement_modes {

    struct Cursor has drop {
        data: vector<u8>,
        offset: u64,
    }

    public entry fun settle_hog_ring(solver: &signer, batch: vector<u8>) {
        abort 0
    }

    struct BatchLeg has drop {
        kind: u8,
        intent: hoglet_intents::types::Intent,
        pubkey: vector<u8>,
        signature: vector<u8>,
        fill: u64,
        single_dex_ids: vector<u8>,
        single_pools: vector<address>,
        single_token_outs: vector<address>,
        split_amounts: vector<u64>,
        split_dex_ids: vector<vector<u8>>,
        split_pools: vector<vector<address>>,
        split_token_outs: vector<vector<address>>,
    }

    public entry fun settle_hog_batch(solver: &signer, batch: vector<u8>) {
        abort 0
    }

}
