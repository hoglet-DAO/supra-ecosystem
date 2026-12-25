/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::settlement_modes`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::settlement_modes {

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

    struct Cursor has drop {
        data: vector<u8>,
        offset: u64,
    }

    public entry fun settle_hog_batch(arg0: &signer, arg1: vector<u8>) {
        abort 0
    }

    public entry fun settle_hog_ring(arg0: &signer, arg1: vector<u8>) {
        abort 0
    }

}
