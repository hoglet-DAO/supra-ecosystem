/// Interface derived from the project testnet source for `hoglet_intents_xchain::xchain_orders`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_orders {

    struct OrderKeyPreimageFlexXChain has copy, drop, store {
        verifying_contract: address,
        domain_tag: vector<u8>,
        maker: address,
        nonce: u64,
        token_in: address,
        amount_in: u64,
        dest_chain_id: u64,
        dest_token: address,
        dest_recipient: address,
        start_amount_out: u256,
        min_amount_out: u256,
        min_slice_in: u64,
        deadline: u64,
    }

    struct Order has copy, drop, store {
        maker: address,
        nonce: u64,
        token_in: address,
        amount_in: u64,
        dest_chain_id: u64,
        recorder_policy_id: u64,
        verification_policy_id: u64,
        dest_token: address,
        dest_recipient: address,
        start_amount_out: u256,
        min_amount_out: u256,
        start_time: u64,
        min_slice_in: u64,
        deadline: u64,
        fee_bps: u64,
        treasury: address,
        hypernova_chain_id: u64,
    }

    struct OrderRecord has copy, drop, store {
        order: Order,
        status: u8,
        filled_amount_in: u64,
        leased_amount_in: u64,
        fee_charged: u64,
    }

    struct OrdersState has key {
        orders: supra_framework::table::Table<vector<u8>, OrderRecord>,
    }

    struct XChainOrderOpened has drop, store {
        order_key: vector<u8>,
        maker: address,
        nonce: u64,
        token_in: address,
        amount_in: u64,
        dest_chain_id: u64,
        recorder_policy_id: u64,
        verification_policy_id: u64,
        dest_token: address,
        dest_recipient: address,
        start_amount_out: u256,
        min_amount_out: u256,
        start_time: u64,
        min_slice_in: u64,
        deadline: u64,
        fee_bps: u64,
        treasury: address,
        hypernova_chain_id: u64,
    }

    struct XChainOrderCancelled has drop, store {
        order_key: vector<u8>,
        maker: address,
        filled_amount_in: u64,
        leased_amount_in: u64,
    }

    struct XChainOrderExpired has drop, store {
        order_key: vector<u8>,
        maker: address,
        filled_amount_in: u64,
    }

    struct XChainOrderSliceLeased has drop, store {
        order_key: vector<u8>,
        lease_id: u64,
        solver_source: address,
        evm_solver: address,
        amount_in: u64,
        fill_deadline: u64,
    }

    struct XChainOrderSliceFilled has drop, store {
        order_key: vector<u8>,
        lease_id: u64,
        solver_source: address,
        evm_solver: address,
        token_in: address,
        fill_amount_in: u64,
        amount_out: u256,
        slice_fee: u64,
        remaining_in: u64,
        log_hash: vector<u8>,
        solver_received: u64,
        fee_received: u64,
    }

    struct XChainOrderFilled has drop, store {
        order_key: vector<u8>,
        filled_amount_in: u64,
        fee_charged: u64,
    }

    #[view]
    public fun status_open(): u8 {
        abort 0
    }

    #[view]
    public fun status_filled(): u8 {
        abort 0
    }

    #[view]
    public fun status_cancelled(): u8 {
        abort 0
    }

    #[view]
    public fun status_expired(): u8 {
        abort 0
    }

    #[view]
    public fun compute_order_key(maker: address, nonce: u64, token_in: address, amount_in: u64, dest_chain_id: u64, dest_token: address, dest_recipient: address, start_amount_out: u256, min_amount_out: u256, min_slice_in: u64, deadline: u64): vector<u8> {
        abort 0
    }

    public entry fun open_order(maker: &signer, nonce: u64, token_in: address, amount_in: u64, dest_chain_id: u64, dest_token: address, dest_recipient: address, start_amount_out: u256, min_amount_out: u256, min_slice_in: u64, deadline: u64) {
        abort 0
    }

    public entry fun acquire_lease(solver: &signer, order_key: vector<u8>, amount_in: u64) {
        abort 0
    }

    public entry fun expire_lease(lease_id: u64) {
        abort 0
    }

    public(friend) fun settle_flex_lease( lease_id: u64, order_key: vector<u8>, token_out: address, amount_out: u256, recipient: address, evm_solver: address, deadline: u64, fill_amount_in: u64, log_hash: vector<u8>, now_secs: u64, ) {
        abort 0
    }

    public entry fun cancel_order(maker: &signer, order_key: vector<u8>) {
        abort 0
    }

    public entry fun close_expired_order(order_key: vector<u8>) {
        abort 0
    }

    #[view]
    public fun get_order_status(order_key: vector<u8>): u8 {
        abort 0
    }

    #[view]
    public fun get_fill_progress(order_key: vector<u8>): (u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun order_available_to_lease(order_key: vector<u8>): u64 {
        abort 0
    }

    #[view]
    public fun quote_min_out(order_key: vector<u8>, fill_amount_in: u64): u256 {
        abort 0
    }

    #[view]
    public fun get_order_policies(order_key: vector<u8>): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_order_core(order_key: vector<u8>): (address, u64, address, u64, u256, u256, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_order_dest(order_key: vector<u8>): (u64, address, address, u64, address, u64) {
        abort 0
    }

}
