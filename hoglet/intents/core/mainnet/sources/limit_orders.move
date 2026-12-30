/// Interface derived from the project mainnet source for `hoglet_intents_core::limit_orders`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::limit_orders {

    struct LimitOrder has store {
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
        start_amount_out: u64,
        min_amount_out: u64,
        start_time: u64,
        deadline: u64,
        min_fill_bps: u16,
        integrator_fee_bps: u64,
        integrator_recipient: address,
        unwrap_supra_out: bool,
        filled_amount_in: u64,
        remaining_amount_in: u64,
        status: u8,
    }

    struct LimitOrderState has key {
        next_order_id: u64,
        orders: supra_framework::table::Table<u64, LimitOrder>,
    }

    struct LimitOrderHashPreimage has copy, drop, store {
        domain_tag: vector<u8>,
        verifying_contract: address,
        order_id: u64,
        maker: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
    }

    struct LimitOrderCreated has drop, store {
        order_id: u64,
        maker: address,
        recipient: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
        start_amount_out: u64,
        min_amount_out: u64,
        start_time: u64,
        deadline: u64,
        min_fill_bps: u16,
        integrator_fee_bps: u64,
        integrator_recipient: address,
        unwrap_supra_out: bool,
    }

    struct LimitOrderCancelled has drop, store {
        order_id: u64,
        maker: address,
        token_in: address,
        refund_amount: u64,
    }

    struct LimitOrderExpired has drop, store {
        order_id: u64,
        maker: address,
        token_in: address,
        refund_amount: u64,
    }

    struct LimitOrderFilled has drop, store {
        order_id: u64,
        maker: address,
        solver: address,
        token_in: address,
        token_out: address,
        fill_amount_in: u64,
        filled_amount_in: u64,
        remaining_amount_in: u64,
        status: u8,
    }

    public entry fun create_limit_order(maker: &signer, recipient: address, token_in: address, token_out: address, amount_in: u64, start_amount_out: u64, min_amount_out: u64, duration_secs: u64, min_fill_bps: u16, integrator_fee_bps: u64, integrator_recipient: address, unwrap_supra_out: bool) {
        abort 0
    }

    public entry fun cancel_limit_order(maker: &signer, order_id: u64) {
        abort 0
    }

    public entry fun refund_expired_limit_order(order_id: u64) {
        abort 0
    }

    public entry fun cancel_limit_order_to_balance(maker: &signer, order_id: u64) {
        abort 0
    }

    public entry fun refund_expired_limit_order_to_balance(order_id: u64) {
        abort 0
    }

    public entry fun settle_limit_order_direct(solver: &signer, order_id: u64, fill_amount_in: u64, amount_out_provided: u64) {
        abort 0
    }

    public entry fun settle_limit_order_single(solver: &signer, order_id: u64, fill_amount_in: u64, dex_ids: vector<u8>, pools: vector<address>, token_outs: vector<address>) {
        abort 0
    }

    public entry fun settle_limit_order_split(solver: &signer, order_id: u64, fill_amount_in: u64, split_amounts: vector<u64>, dex_ids_list: vector<vector<u8>>, pools_list: vector<vector<address>>, token_outs_list: vector<vector<address>>) {
        abort 0
    }

    #[view]
    public fun get_limit_order_count(): u64 {
        abort 0
    }

    #[view]
    public fun get_limit_order_hash(order_id: u64): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_active_limit_order_ids(start: u64, limit: u64): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_limit_order(order_id: u64): ( address, address, address, address, u64, u64, u64, u64, u64, u16, u64, address, bool, u64, u64, u8 ) {
        abort 0
    }

}
