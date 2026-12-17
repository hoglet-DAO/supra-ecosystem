/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::market`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::market {

    struct MarketData has copy, drop, store, key {
        resolver: address,
        expires_at: u64,
        starts_at: u64,
        creator_fee_bps: u64,
        creator: address,
        resolved_at: u64,
        protocol_fee_bps_override: u64,
        outcome_count: u8,
        winning_outcome: u8,
        status: u8,
        override_protocol_fee_bps: bool,
        collateral_token: address,
        resolved_by: address,
        initial_shares_per_outcome: u64,
        collateral_amount: u64,
        redeemable_amount_per_share: u64,
        resolver_fee: u64,
        alpha_config: hypemarket_core::alpha_curve_config::AlphaCurveConfig,
        creator_refund: u64,
    }

    struct MarketManager has key {
        obj_extend_ref: supra_framework::object::ExtendRef,
    }

    struct UpdateSuggestion has store, key {
        metadata_uri: supra_framework::string::String,
        suggested_expires_at: u64,
        suggestion_expires_at: u64,
    }

    public entry fun resolve(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun calculate_purchase_cost(
        arg0: address,
        arg1: vector<u8>,
        arg2: vector<u64>
    ): u64 {
        abort 0
    }

    #[view]
    public fun calculate_sale_return(
        arg0: address,
        arg1: vector<u8>,
        arg2: vector<u64>
    ): u64 {
        abort 0
    }

    public entry fun buy(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun buy_with_coin<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun cancel_market(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun close(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun code_to_decision(
        arg0: u8
    ): u8 {
        abort 0
    }

    public(friend) fun create_market_data(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: address,
        arg5: u8,
        arg6: address,
        arg7: u64,
        arg8: hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): hypemarket_core::market::MarketData {
        abort 0
    }

    #[view]
    public fun get_alpha_config_vec(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_collateral_amount(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_collateral_token(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_creation_cost(
        arg0: vector<u64>,
        arg1: u64,
        arg2: u8
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_market_data(
        arg0: address
    ): hypemarket_core::market::MarketData {
        abort 0
    }

    #[view]
    public fun get_outcome_count(
        arg0: address
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_precision_factor(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_prices(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_redeemable_amount_per_share(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_supplies(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_winning_outcome(
        arg0: address
    ): u8 {
        abort 0
    }

    public(friend) fun init_market(
        arg0: &supra_framework::object::ConstructorRef,
        arg1: hypemarket_core::market::MarketData,
        arg2: &signer,
        arg3: address
    ) {
        abort 0
    }

    #[view]
    public fun is_market_void_closed(
        arg0: address
    ): bool {
        abort 0
    }

    public fun market_status_to_string(
        arg0: u8
    ): vector<u8> {
        abort 0
    }

    public entry fun pause(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun rebalance(
        arg0: &signer,
        arg1: address,
        arg2: vector<u64>,
        arg3: u8,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun redeem(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun respond_to_update_request(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun review_market(
        arg0: &signer,
        arg1: address,
        arg2: u8,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun sell(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u64>,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun unpause(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun void(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }
}
