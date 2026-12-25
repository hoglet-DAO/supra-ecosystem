/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::limit_orders`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::limit_orders {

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

    struct LimitOrderCancelled has drop, store {
        order_id: u64,
        maker: address,
        token_in: address,
        refund_amount: u64,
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

    struct LimitOrderHashPreimage has copy, drop, store {
        domain_tag: vector<u8>,
        verifying_contract: address,
        order_id: u64,
        maker: address,
        token_in: address,
        token_out: address,
        amount_in: u64,
    }

    struct LimitOrderState has key {
        next_order_id: u64,
        orders: supra_framework::table::Table<u64, hoglet_intents::limit_orders::LimitOrder>,
    }

    public entry fun cancel_limit_order(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun create_limit_order(arg0: &signer, arg1: address, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u16, arg9: u64, arg10: address, arg11: bool) {
        abort 0
    }

    #[view]
    public fun get_limit_order(arg0: u64): (address, address, address, address, u64, u64, u64, u64, u64, u16, u64, address, bool, u64, u64, u8) {
        abort 0
    }

    #[view]
    public fun get_limit_order_count(): u64 {
        abort 0
    }

    #[view]
    public fun get_limit_order_hash(arg0: u64): vector<u8> {
        abort 0
    }

    public entry fun refund_expired_limit_order(arg0: u64) {
        abort 0
    }

    public entry fun settle_limit_order_direct(arg0: &signer, arg1: u64, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun settle_limit_order_single(arg0: &signer, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: vector<address>, arg5: vector<address>) {
        abort 0
    }

    public entry fun settle_limit_order_split(arg0: &signer, arg1: u64, arg2: u64, arg3: vector<u64>, arg4: vector<vector<u8>>, arg5: vector<vector<address>>, arg6: vector<vector<address>>) {
        abort 0
    }

}
