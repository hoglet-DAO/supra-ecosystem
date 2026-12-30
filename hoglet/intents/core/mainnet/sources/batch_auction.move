/// Interface derived from the project mainnet source for `hoglet_intents_core::batch_auction`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::batch_auction {

    struct BatchOrder has copy, drop, store {
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
        min_amount_out: u64,
        nonce: u64,
        deadline: u64,
        integrator_fee_bps: u64,
        integrator_recipient: address,
    }

    struct TokenPrice has copy, drop, store {
        token: address,
        price: u256,
    }

    struct BatchDomain has copy, drop, store {
        domain_tag: vector<u8>,
        chain_id: u8,
        verifying_contract: address,
    }

    struct BatchEnvelope has copy, drop, store {
        domain: BatchDomain,
        order: BatchOrder,
    }

    struct BatchPayload has copy, drop, store {
        orders: vector<BatchOrder>,
        fills: vector<u64>,
        prices: vector<TokenPrice>,
    }

    struct BatchState has key {
        next_batch_id: u64,
    }

    struct BatchSettled has drop, store {
        batch_id: u64,
        solver: address,
        order_count: u64,
        price_count: u64,
    }

    struct BatchOrderFilled has drop, store {
        batch_id: u64,
        solver: address,
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
        fill_amount_in: u64,
        nonce: u64,
        order_hash: vector<u8>,
        gross_amount_out: u64,
        net_amount_out: u64,
        fee: u64,
        integrator_fee: u64,
        integrator_recipient: address,
    }

    public fun new_batch_order(maker: address, recipient: address, token_in: address, token_out: address, amount_in: u64, min_amount_out: u64, nonce: u64, deadline: u64, integrator_fee_bps: u64, integrator_recipient: address): BatchOrder {
        abort 0
    }

    public fun new_token_price(token: address, price: u256): TokenPrice {
        abort 0
    }

    public fun signing_bytes(order: &BatchOrder): vector<u8> {
        abort 0
    }

    public fun batch_order_hash(order: &BatchOrder): vector<u8> {
        abort 0
    }

    public fun encode_payload(orders: vector<BatchOrder>, fills: vector<u64>, prices: vector<TokenPrice>): vector<u8> {
        abort 0
    }

    public fun preview_batch_out(amount_in: u64, price_in: u256, price_out: u256): u64 {
        abort 0
    }

    public fun preview_batch_fill(order: &BatchOrder, fill_amount_in: u64, price_in: u256, price_out: u256): (u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun settle_batch(solver: &signer, payload: vector<u8>, pubkeys: vector<vector<u8>>, signatures: vector<vector<u8>>) {
        abort 0
    }

}
