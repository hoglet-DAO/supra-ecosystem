/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::market_factory`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::market_factory {

    struct MarketCreated has drop, store {
        market: address,
        creator: address,
        version_id: u8,
        starts_at: u64,
        expires_at: u64,
        collateral_token: address,
        outcome_count: u8,
        initial_shares_per_outcome: u64,
        creator_fee_bps: u64,
        meta_data_uri: supra_framework::string::String,
        alpha_config: hypemarket_core::alpha_curve_config::AlphaCurveConfig,
        resolver: address,
    }

    struct MarketRegistry has key {
        market_registry: supra_framework::table::Table<address, hypemarket_core::market_factory::MarketRegistryData>,
    }

    struct MarketRegistryData has drop, store {
        enabled: bool,
        version: u16,
    }

    public entry fun create_market(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: supra_framework::string::String,
        arg7: vector<u64>,
        arg8: address
    ) {
        abort 0
    }

    public entry fun create_market_with_coin<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: supra_framework::string::String,
        arg7: vector<u64>,
        arg8: address
    ) {
        abort 0
    }
}
