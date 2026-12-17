/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::market_config_manager`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::market_config_manager {

    struct CollateralConfig has copy, drop, store {
        allowed: bool,
        min_initial_collateral_amount: u64,
        max_creator_fee_bps: u64,
        collateral_for_max_fee: u64,
        min_trade_size_in_collateral: u64,
        max_trade_size_in_collateral: u64,
    }

    struct CollateralTokenConfigSet has drop, store {
        token: address,
        config: hypemarket_core::market_config_manager::CollateralConfig,
    }

    struct MarketConfig has key {
        protocol_fee_bps: u64,
        user_fee_bps: u64,
        treasury: address,
        private_market_enabled: bool,
        paused: bool,
        resolution_default_period: u64,
        closing_default_period: u64,
        resolution_period: u64,
        market_creation_interval: u64,
        collateral_tokens: supra_framework::table::Table<address, hypemarket_core::market_config_manager::CollateralConfig>,
        resolvers: supra_framework::table::Table<address, hypemarket_core::market_config_manager::ResolverConfig>,
    }

    struct PauseStatusSet has drop, store {
        paused: bool,
    }

    struct PrivateMarketEnabledSet has drop, store {
        private_market_enabled: bool,
    }

    struct ProtocolFeeBpsSet has drop, store {
        protocol_fee_bps: u64,
    }

    struct ResolutionClosingPeriodSet has drop, store {
        period: u64,
    }

    struct ResolutionDefaultPeriodSet has drop, store {
        period: u64,
    }

    struct ResolutionPeriodSet has drop, store {
        period: u64,
    }

    struct ResolverConfig has copy, drop, store {
        allowed: bool,
        is_public: bool,
        fee_bps: u64,
    }

    struct ResolverConfigSet has drop, store {
        resolver: address,
        config: hypemarket_core::market_config_manager::ResolverConfig,
    }

    struct TreasurySet has drop, store {
        treasury: address,
    }

    struct UserFeeBpsSet has drop, store {
        user_fee_bps: u64,
    }

    public fun allowed(
        arg0: &hypemarket_core::market_config_manager::CollateralConfig
    ): bool {
        abort 0
    }

    public fun assert_not_paused() {
        abort 0
    }

    #[view]
    public fun calculate_allowed_creator_fee_bps(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    public fun fee_bps(
        arg0: &hypemarket_core::market_config_manager::ResolverConfig
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_closing_default_period(): u64 {
        abort 0
    }

    #[view]
    public fun get_collateral_config(
        arg0: address
    ): hypemarket_core::market_config_manager::CollateralConfig {
        abort 0
    }

    #[view]
    public fun get_private_market_enabled(): bool {
        abort 0
    }

    #[view]
    public fun get_protocol_fee_bps(): u64 {
        abort 0
    }

    #[view]
    public fun get_resolution_default_period(): u64 {
        abort 0
    }

    #[view]
    public fun get_resolution_period(): u64 {
        abort 0
    }

    #[view]
    public fun get_resolver_config(
        arg0: address
    ): hypemarket_core::market_config_manager::ResolverConfig {
        abort 0
    }

    #[view]
    public fun get_resolver_fee_bps(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_treasury(): address {
        abort 0
    }

    #[view]
    public fun get_user_fee_bps(): u64 {
        abort 0
    }

    public fun is_public(
        arg0: &hypemarket_core::market_config_manager::ResolverConfig
    ): bool {
        abort 0
    }

    #[view]
    public fun is_resolver_allowed(
        arg0: address
    ): bool {
        abort 0
    }

    public fun max_creator_fee_bps(
        arg0: &hypemarket_core::market_config_manager::CollateralConfig
    ): u64 {
        abort 0
    }

    public fun max_trade_size_in_collateral(
        arg0: &hypemarket_core::market_config_manager::CollateralConfig
    ): u64 {
        abort 0
    }

    public fun min_initial_collateral_amount(
        arg0: &hypemarket_core::market_config_manager::CollateralConfig
    ): u64 {
        abort 0
    }

    public fun min_trade_size_in_collateral(
        arg0: &hypemarket_core::market_config_manager::CollateralConfig
    ): u64 {
        abort 0
    }

    public entry fun set_collateral_token_config(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ) {
        abort 0
    }

    public fun set_collateral_token_config_internal(
        arg0: &signer,
        arg1: address,
        arg2: hypemarket_core::market_config_manager::CollateralConfig
    ) {
        abort 0
    }

    public entry fun set_pause_status(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_private_market_enabled(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_protocol_fee_bps(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_resolution_closing_period(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_resolution_default_period(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_resolution_period(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_resolver_config(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

    public fun set_resolver_config_internal(
        arg0: &signer,
        arg1: address,
        arg2: hypemarket_core::market_config_manager::ResolverConfig
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_user_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
