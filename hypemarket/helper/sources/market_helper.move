/// Interface extracted from Supra mainnet ABI for `0x60063863e728b3be5c994c3474e08410cc6e8c1ea9cd4bddc07112bd267d6151::market_helper`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_helper::market_helper {

    struct MarketUserSummary has drop, store {
        outcome_amounts: vector<u64>,
        winning_outcome_amount: u64,
        redeemable_amount: u64,
        market_data: hypemarket_core::market::MarketData,
        current_price: vector<u64>,
    }

    struct PriceImpactResult has drop, store {
        current_price: u64,
        average_price: u64,
        price_diff_negative: bool,
        price_diff_abs: u64,
        price_impact_bps_negative: bool,
        price_impact_bps_abs: u64,
    }

    #[view]
    public fun get_alpha_config_for_fixed_alpha(
        arg0: u64
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_buy_price_impact_bps(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): hypemarket_helper::market_helper::PriceImpactResult {
        abort 0
    }

    #[view]
    public fun get_c1_c2_for_alpha_curve(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_initial_shares_for_collateral(
        arg0: vector<u64>,
        arg1: u8,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_market_data_batch(
        arg0: vector<address>
    ): vector<hypemarket_core::market::MarketData> {
        abort 0
    }

    #[view]
    public fun get_market_user_summary(
        arg0: address,
        arg1: address
    ): hypemarket_helper::market_helper::MarketUserSummary {
        abort 0
    }

    #[view]
    public fun get_market_user_summary_batch(
        arg0: vector<address>,
        arg1: address
    ): vector<hypemarket_helper::market_helper::MarketUserSummary> {
        abort 0
    }

    #[view]
    public fun get_potential_return(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_potential_returns(
        arg0: address,
        arg1: vector<u8>,
        arg2: vector<u64>
    ): (vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_redeemable_amount(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_sell_price_impact_bps(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): hypemarket_helper::market_helper::PriceImpactResult {
        abort 0
    }

    #[view]
    public fun get_shares_for_collateral(
        arg0: vector<u64>,
        arg1: vector<u64>,
        arg2: u8,
        arg3: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_shares_for_collateral_in_market(
        arg0: address,
        arg1: u8,
        arg2: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun owns_token_v1(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun token_v1_balance(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): u64 {
        abort 0
    }
}
