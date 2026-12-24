/// Interface extracted from Supra testnet ABI for `0x75a0796a35ccfd2870308cef335f50da39466b5223264b6bbf7bdaec1e65d60c::xchain_escrow`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain_flex::xchain_escrow {

    struct EscrowState has key {
        escrow_addr: address,
        extend_ref: supra_framework::object::ExtendRef,
        orders: supra_framework::table::Table<vector<u8>, hoglet_intents_xchain_flex::xchain_escrow::OrderRecord>,
        used_logs: supra_framework::table::Table<vector<u8>, bool>,
    }

    struct Order has copy, drop, store {
        maker: address,
        nonce: u64,
        token_in: address,
        amount_in: u64,
        dest_chain_id: u64,
        dest_token: address,
        dest_recipient: address,
        min_amount_out: u256,
        min_slice_in: u64,
        deadline: u64,
        expires_at: u64,
        fee_bps: u64,
        treasury: address,
        dest_recorder: address,
        hypernova_chain_id: u64,
    }

    struct OrderFilled has drop, store {
        order_key: vector<u8>,
        filled_amount_in: u64,
        fee_charged: u64,
    }

    struct OrderKeyPreimageFlex has copy, drop, store {
        verifying_contract: address,
        domain_tag: vector<u8>,
        maker: address,
        nonce: u64,
        token_in: address,
        amount_in: u64,
        dest_chain_id: u64,
        dest_token: address,
        dest_recipient: address,
        min_amount_out: u256,
        min_slice_in: u64,
        deadline: u64,
    }

    struct OrderOpened has drop, store {
        order_key: vector<u8>,
        maker: address,
        nonce: u64,
        token_in: address,
        amount_in: u64,
        dest_chain_id: u64,
        dest_token: address,
        dest_recipient: address,
        min_amount_out: u256,
        min_slice_in: u64,
        deadline: u64,
        expires_at: u64,
        fee_bps: u64,
        treasury: address,
        dest_recorder: address,
        hypernova_chain_id: u64,
    }

    struct OrderRecord has drop, store {
        order: hoglet_intents_xchain_flex::xchain_escrow::Order,
        status: u8,
        filled_amount_in: u64,
        fee_charged: u64,
    }

    struct OrderRefunded has drop, store {
        order_key: vector<u8>,
        maker: address,
        refund_amount: u64,
        filled_amount_in: u64,
    }

    struct OrderSliceFilled has drop, store {
        order_key: vector<u8>,
        solver_source: address,
        evm_solver: address,
        token_in: address,
        fill_amount_in: u64,
        amount_out: u256,
        slice_fee: u64,
        remaining_in: u64,
        log_hash: vector<u8>,
    }

    #[view]
    public fun compute_order_key(
        arg0: address,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: address,
        arg7: u256,
        arg8: u64,
        arg9: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun escrow_address(): address {
        abort 0
    }

    #[view]
    public fun get_fill_progress(
        arg0: vector<u8>
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_order(
        arg0: vector<u8>
    ): hoglet_intents_xchain_flex::xchain_escrow::Order {
        abort 0
    }

    #[view]
    public fun get_order_status(
        arg0: vector<u8>
    ): u8 {
        abort 0
    }

    #[view]
    public fun is_log_used(
        arg0: vector<u8>
    ): bool {
        abort 0
    }

    public entry fun open_order(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: address,
        arg7: u256,
        arg8: u64,
        arg9: u64
    ) {
        abort 0
    }

    public entry fun refund_order(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun route_for_order(
        arg0: vector<u8>
    ): (address, u64) {
        abort 0
    }

    public(friend) fun settle_slice(
        arg0: hoglet_intents_xchain_flex::xchain_payload::FillSlice,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun status_filled(): u8 {
        abort 0
    }

    #[view]
    public fun status_open(): u8 {
        abort 0
    }

    #[view]
    public fun status_refunded(): u8 {
        abort 0
    }

}
